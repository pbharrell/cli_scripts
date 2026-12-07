#!/bin/bash

width=$(tput cols)
delta_args=(--paging=never)

if [ "$width" -ge 130 ]; then
  delta_args+=(--side-by-side)
fi

echo "$@" >&2
exec delta "${delta_args[@]}"
