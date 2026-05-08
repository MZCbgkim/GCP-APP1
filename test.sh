#!/bin/bash
# Simple test script for Jenkins pipeline
# This script runs basic validation checks

echo "=== Running Tests ==="

# Test 1: Check if Jenkinsfile exists
if [ -f "Jenkinsfile" ]; then
    echo "[PASS] Jenkinsfile exists"
else
    echo "[FAIL] Jenkinsfile not found"
    exit 1
fi

# Test 2: Validate Jenkinsfile contains pipeline block
if grep -q "pipeline" Jenkinsfile; then
    echo "[PASS] Jenkinsfile contains pipeline definition"
else
    echo "[FAIL] Jenkinsfile missing pipeline definition"
    exit 1
fi

# Test 3: Verify all required stages are defined
for stage in "Source" "Build" "Test" "Deploy"; do
    if grep -q "$stage" Jenkinsfile; then
        echo "[PASS] Stage '$stage' is defined"
    else
        echo "[FAIL] Stage '$stage' is missing"
        exit 1
    fi
done

echo ""
echo "=== All tests passed ==="
exit 0
