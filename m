From: "K4rlosReyes" <K4rlosReyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Mon, 10 Feb 2025 11:39:17 +0000
Message-ID: <380873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873
X-GitHub-Login: K4rlosReyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Add metaflow Python package

Added metaflow, a Python library developed by Netflix that helps data scientists build and manage real-life data science projects. Metaflow provides a unified API to manage various infrastructure stacks, and helps data scientists focus on data science instead of engineering.

Added my information to the maintainers list.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Verified metaflow CLI tool works with `metaflow --help`
  - Tested Python import functionality using `pythonImportsCheck`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Package builds successfully and passes basic functionality tests. The package includes:
- Core metaflow library
- Command-line interface
- Basic dependencies (boto3, requests)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380873
base-commit: b1ec7fd4d22593bfb7d78c3f60a7361849ae6daa
