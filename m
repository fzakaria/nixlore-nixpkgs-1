From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: enable `renderdoc` for aarch64-linux
Date: Tue, 17 Dec 2024 21:11:57 +0000
Message-ID: <365995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365995
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upstream should support the platform, and it's not documented why platforms other than x86 are disabled in nixpkgs.

`nix shell nixpkgs#renderdoc` fails on aarch64-linux, because it is not in the list of allowed host platforms.

Using `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix shell --impure nixpkgs#renderdoc` it does successfully compile and `qrenderdoc` launches.

## Notify maintainers

@AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365995
