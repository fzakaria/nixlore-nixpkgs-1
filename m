From: "phannam" <phannam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to build devenv version 0.6.3
Date: Sun, 07 Apr 2024 06:52:59 +0000
Message-ID: <302274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302274
X-GitHub-Login: phannam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've upgraded MacOS (Apple M1) and unfortunately it kills devenv version 0.6.3 on my laptop, then I follows guidance in the https://devenv.sh/getting-started/#1-install-nix to install nix and devenv. The latest devenv is v1.0.3 that cause many issues to our project when we run devenv up or devenv shell.

I'm stuck at here and don't know next step, except to try building devenv version 0.6.3 from https://github.com/cachix/devenv/tree/v0.6.3

But I don't know how to build it. Many thanks to nix team if we have older devenv version that I could use to install devenv 0.6..

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302274
