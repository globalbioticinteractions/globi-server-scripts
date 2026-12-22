#!/bin/bash
#
# Updates all datasets.
#
set -x

WORK_DIR=$(mktemp -d)

elton ls --work-dir "${WORK_DIR}" --online --no-progress\
| grep -v --file "$GLOBI_LIB_DIR/dataset-excludes.txt"\
| sort\
| uniq\
| xargs -L1 elton update --work-dir "${WORK_DIR}" --no-progress
