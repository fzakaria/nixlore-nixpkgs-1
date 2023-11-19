From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.fileset`: Move introduction section above the functions
Date: Sun, 19 Nov 2023 00:05:28 +0000
Message-ID: <268407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Note**
> This PR was dependent on https://github.com/NixOS/nixpkgs/pull/268389

## Description of changes

Previously the introductory section and the function listings were in
different places. But now nixdoc supports having them together
with https://github.com/nix-community/nixdoc/pull/70!

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Build the Nixpkgs manual
  - [x] Verified that no anchors are broken

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268407
base-commit: d24767aa8b609be59306861f16a4e8bc24723099
