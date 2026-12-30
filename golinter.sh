#!/bin/bash
# shellcheck disable=SC2207
set +e

OP="${1}"
path="${2}"
CONFIG_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/.golangci.yml"

function filterLinter() {
    golangci-lint run --config "${CONFIG_FILE}" --issues-exit-code=1 --timeout=10m --show-stats=false ./...
    status=$?
    if [[ ${status} -ne 0 ]]; then
        exit 1
    fi
}

function testLinter() {
    cd "${path}" >/dev/null || exit
    golangci-lint run --config "${CONFIG_FILE}" --issues-exit-code=1 --timeout=10m --show-stats=false ./...
    status=$?
    cd - >/dev/null || exit
    if [[ ${status} -ne 0 ]]; then
        exit 1
    fi
}

function main() {
    if [ "${OP}" == "filter" ]; then
        filterLinter
    elif [ "${OP}" == "test" ]; then
        testLinter
    fi
}

# run script
main
