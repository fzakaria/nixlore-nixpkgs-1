From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.backendStdenv: can't be an argument to overrideCC
Date: Mon, 04 Mar 2024 10:55:42 +0000
Message-ID: <293205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293205
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Due to the way we abuse `callPackage` to wrap other `callPackage`-ed entities, `overrideCC cudaPackages.backendStdenv newCC` currently fails evaluation ("function called with an unexpected argument et cetera...")

### Steps to reproduce

https://gist.github.com/SomeoneSerge/891ec2b8a05a0a00214e0a395ffd1bd6#file-flake-nix


## Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293205
