#!/bin/bash
#
# sshkeygen_fido2.sh
# Copyright (C) 2026  Jan Mosig
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.
#
# sshkeygen_fido2.sh - Generate FIDO2 resident SSH keys directly on a hardware token that supports it (e.g., YubiKey 5 series).
# Requires FIDO2 support in your local ssh client.
#
# The resulting key will require verification (e.g. PIN) but not touch, making it more convenient to use.

# See https://github.com/gigabitzauber/climoire
#

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <user> <comment>"
    exit 1
fi

user="$1"
comment="$2"
# This is not a real private key file, but ssh-keygen will create it as a placeholder for the resident key on the token. The actual key material is stored on the token and not in this file.
priv_keyfile="${HOME}/.ssh/${user}_id_ed25519_sk"
# -C comment
# -O user has only declarative character
# -N "" force no passphrase
ssh-keygen -t ed25519-sk -O resident -O verify-required -O no-touch-required -C "${comment}" -O application=ssh:"${user}" -O user="${user}" -f "${priv_keyfile}" -N ""

echo "no-touch-required $(cat ${priv_keyfile}.pub)"
