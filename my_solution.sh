#!/bin/bash

DIR="${1%/}"
EXT="${2#.}"

find "$DIR" -type f -name "*.$EXT" -printf '%P\0' \
| xargs --null --max-args=1 dirname \
| grep --invert-match '^\.$' \
| sort --unique --reverse