#! /usr/bin/env bash
#-------------------------------------------------------------------------------
# author: Toni Homedes i Saun (toni@homedes.net)
# date:   November, 2025
# Copyright (c) 2025 Toni Homedes i Saun
# License: GNU General Public License v3.0
#
# This program is free software: you can redistribute it and/or modify it  under
# the terms of the GNU General Public License as published by the Free  Software
# Foundation, either version 3 of the License, or (at  your  option)  any  later
# version.
#
# This program is distributed in the hope that it will be  useful,  but  WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or  FITNESS
# FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License  along  with
# this program. If not, see <https://www.gnu.org/licenses/>.
#
#-------------------------------------------------------------------------------

if declare -rp TONI_BASH_VERSION &>/dev/null 2>&1; then
    # Already loaded
    exit 0
fi

#------------------------------------------------------------------------------
#   F U N C T I O N S
#------------------------------------------------------------------------------

logfmt() { echo "[$(date +'%Y-%m-%dT%H:%M:%S%z')]: $*"; }
info() { logfmt INFO "$@"; }
warn() { logfmt WARNING "$@"; }
error() { logfmt ERROR "$@" >&2; }

var_exists() { declare -rp "$1" >/dev/null 2>&1; }
func_exists() { declare -rf "$1" >/dev/null 2>&1; }

# Do something if $1 is a dir. Usage: if_dir /tmp echo "It's a dir"
if_dir () { local d="$1"; shift; [[ -d $d ]] && "$@" "$d"; }

# set a var with given name
var_set () { IFS= read -r "$1" <<<"$2"; }         # use: var_set x 42
var_exp () { var_set "$1" "$2"; export "${1?}"; } # use: var_exp y hello

# easily manipulate _any_ list of the form a:b:c; also exports the list
list_remove  () { local L=":${!1}:"; L="${L/:$2:/:}";
                  var_set "$1" <<<"${L:1:-1}"; export "${1?}"; }
list_append  () { list_remove "$@"; var_exp "$1" "${!1}${!1:+:}$2"; }
list_prepend () { list_remove "$@"; var_exp "$1" "$2${!1:+:}${!1}"; }

#  Path manipulation
path_remove  () { local P=":$PATH:"; P="${P/:$1:/:}"; export PATH="${P:1:-1}"; }
path_append  () { path_remove "$1"; export PATH="$PATH:$1"; }
path_prepend () { path_remove "$1"; export PATH="$1:$PATH"; }

#   Miscellanous
is_installed () { type "$1" > /dev/null 2>&1; }  # true if installed
