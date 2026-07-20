#!/bin/bash
set -e -u -x

subid="$1"

mkdir -p "${PWD}/.git/tmp/wkdir"

mkdir -p "outputs"
singularity run \
    -B "${PWD}" \
    --cleanenv \
    --containall \
    --no-home \
    --no-mount \
    home,cwd \
    --net \
    --network \
    none \
    --pwd \
    / \
    "containers/.datalad/environments/toy-bids-app/image" \
        "${PWD}/sourcedata/raw" \
        "${PWD}/outputs" \
        participant \
        --participant_label "${subid}"

cd outputs
7z a ../"${subid}_toy-bids-app-0-1-0.zip" "toy-bids-app"
cd ..
rm -rf outputs .git/tmp/wkdir
