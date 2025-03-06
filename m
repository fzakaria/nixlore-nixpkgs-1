From: "hlad" <hlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] errbot: missing setuptools dependency for pkg_resources
Date: Thu, 06 Mar 2025 10:57:23 +0000
Message-ID: <387562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387562
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


errbot needs setuptools as dependency for loading plugins, resolves this error: `ModuleNotFoundError: No module named 'pkg_resources'`


- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/387562
base-commit: caa56ae107149c8c73a0544429b6dd66b614aa8f
