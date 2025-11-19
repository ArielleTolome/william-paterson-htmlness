#!/bin/bash
if grep -q "feedbucket.com" academics.html; then
  echo "FAIL: Old script found."
  exit 1
fi
if ! grep -q "https://www.wpunj.edu/human-resources/announcements/" academics.html; then
  echo "FAIL: New link not found."
  exit 1
fi
echo "PASS"
exit 0