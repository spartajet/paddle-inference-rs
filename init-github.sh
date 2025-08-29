#!/bin/bash

# paddle-inference-rs GitHub Initialization Script
# This script helps set up a new GitHub repository for the paddle-inference-rs project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if git is installed
if ! command -v git &> /dev/null; then
    print_error "Git is not installed. Please install git first."
    exit 1
fi

# Check if we're in a git repository
if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    print_status "Initializing new git repository..."
    git init
fi

# Add all files to git
print_status "Adding files to git..."
git add .

# Check if there are any changes to commit
if git diff --cached --quiet; then
    print_warning "No changes to commit"
else
    print_status "Committing initial files..."
    git commit -m "Initial commit: PaddlePaddle inference Rust bindings

    - Safe Rust wrappers for PaddlePaddle C API
    - Config and Predictor implementations
    - Tensor operations and memory management
    - Cross-platform support (Windows/Linux/macOS)
    - MIT license and comprehensive documentation
    - Examples and error handling"
fi

# Check if remote origin already exists
if git remote get-url origin &> /dev/null; then
    print_warning "Remote origin already exists: $(git remote get-url origin)"
    read -p "Do you want to continue with existing remote? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_status "Please update the remote URL manually or create a new repository."
        exit 0
    fi
else
    print_status "Please create a new repository on GitHub and then run:"
    echo "git remote add origin https://github.com/your-username/paddle-inference-rs.git"
    echo "git push -u origin main"
fi

# Create GitHub repository instructions
echo
print_success "Git repository setup complete!"
echo
echo "Next steps:"
echo "1. Create a new repository on GitHub: https://github.com/new"
echo "2. Set repository name: paddle-inference-rs"
echo "3. Set description: Rust bindings for PaddlePaddle inference library"
echo "4. Choose visibility (public/private)"
echo "5. DO NOT initialize with README (we already have one)"
echo "6. Run the following commands:"
echo
echo "   git remote add origin https://github.com/your-username/paddle-inference-rs.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo
echo "7. After pushing, create a release:"
echo "   git tag v0.1.0"
echo "   git push origin v0.1.0"
echo
echo "8. Publish to crates.io:"
echo "   cargo publish --registry crates-io"

# Create GitHub workflow directory if it doesn't exist
mkdir -p .github/workflows

print_success "GitHub initialization script completed!"
