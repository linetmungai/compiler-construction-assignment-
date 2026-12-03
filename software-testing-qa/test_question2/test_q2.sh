#!/usr/bin/env bash
set -e

LEX_FILE="recognize_verbs.l"          # Update to match your group's filename
TEST_INPUT="test_q2.txt"
EXPECTED="expected_q2.txt"
ACTUAL="actual_q2.txt"

echo "Compiling $LEX_FILE..."
flex "$LEX_FILE"
gcc lex.yy.c -o q2_scanner -lfl

echo "Running test cases..."
./q2_scanner < "$TEST_INPUT" > "$ACTUAL"

if diff -u "$EXPECTED" "$ACTUAL"; then
    echo "✅ ALL QUESTION 2 TESTS PASSED!"
else
    echo "❌ TEST FAILED: Output differs from expected."
    exit 1
fi

# Clean up build artifacts
rm -f lex.yy.c q2_scanner "$ACTUAL"