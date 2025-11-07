#!/bin/bash

# Security Audit Remediation Script
# For Test Repository - GitHub Token Exposure Fix
# Usage: ./remediation_script.sh

set -e

echo "=== Security Audit Remediation Script ==="
echo "Repository: Test"
echo "Issue: GitHub Token Exposure in .git/config"
echo "Date: $(date)"
echo

# Check if we're in the right directory
if [ ! -f ".git/config" ]; then
    echo "ERROR: .git/config not found. Please run this script from the repository root."
    exit 1
fi

# Backup current config
echo "Creating backup of current .git/config..."
cp .git/config .git/config.backup.$(date +%Y%m%d_%H%M%S)

# Show current remote URL
echo "Current remote configuration:"
git remote -v
echo

# Check if token is exposed
if grep -q "ghs_.*@github.com" .git/config; then
    echo "⚠️  WARNING: GitHub token detected in remote URL"
    echo "Exposed token found in .git/config"
    echo
    echo "Recommended actions:"
    echo "1. Immediately revoke the exposed token in GitHub settings"
    echo "2. Choose a new authentication method:"
    echo "   a) SSH (recommended): git remote set-url origin git@github.com:nagual2/Test.git"
    echo "   b) New token: git remote set-url origin https://nagual2:NEW_TOKEN@github.com/nagual2/Test.git"
    echo "   c) No token (if public): git remote set-url origin https://github.com/nagual2/Test.git"
    echo
    echo "Example SSH setup:"
    echo "  git remote set-url origin git@github.com:nagual2/Test.git"
    echo
    echo "After updating the remote URL, test with:"
    echo "  git remote -v"
    echo "  git fetch origin"
    echo
else
    echo "✅ No exposed GitHub token found in .git/config"
fi

echo
echo "=== Additional Security Recommendations ==="
echo "1. Set up pre-commit hooks for secret scanning:"
echo "   echo 'gitleaks protect --verbose --staged' > .git/hooks/pre-commit"
echo "   chmod +x .git/hooks/pre-commit"
echo
echo "2. Add Gitleaks to CI/CD pipeline"
echo "3. Use environment variables for sensitive configuration"
echo "4. Regular security audits (quarterly)"
echo
echo "=== Remediation Complete ==="