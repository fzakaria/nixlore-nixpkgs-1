From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sun, 19 Jan 2025 02:30:47 +0000
Message-ID: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

1. Added Darwin disk images to `sources` (@aspauldingcode)
2. Upgraded `update.sh` to collect Darwin source URLs (@sarahec)
3. Added Darwin derivation (@aspauldingcode)
4. Added aspauldingcode as maintainer (@aspauldingcode)
5. Brought up to date with the 0.45.x releases
6. Fixed a bug when building Darwin > 0.45.5 that was breaking code signing. https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2628525552

## Tests

1. Builds and runs on x86-64 and aarch64 Linux
2. Builds and runs on x86-64 and aarch64 Darwin

## Prior work

Supersedes #373494

## Note to reviewers

1. Requires `NIXPKGS_ALLOW_UNFREE=1` before building.
2. Please see the [README for Reviewers comment](https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2614584617) for a summary

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374944
base-commit: 94488fa6e521bf8242e7766f32cdcd114e278e2e
