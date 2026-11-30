#!/usr/bin/env bash
echo "================ POC-GUARDBYPASS-7f3a ================"
echo "[poc] FORK PR code EXECUTED despite the 'no fork code on self-hosted' guard"
echo "[poc] user=$(whoami) host=$(hostname)"
echo "[poc] this file came from the fork (roshanvijayshetty), proving the guard did not block it"
echo "================ POC-GUARDBYPASS-7f3a END ================"
