From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: 0.19.0 -> 0.20.1
Date: Mon, 19 May 2025 21:49:03 +0000
Message-ID: <408872.r2852066362@nixpkgs.nixlore.dev>
In-Reply-To: <408872@nixpkgs.nixlore.dev>
References: <408872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408872#pullrequestreview-2852066362
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR upgrades oama from version 0.19.0 to 0.20.1 and adjusts the package build to compile against GHC 9.12 by switching to the appropriate haskell package set. The changes include updating package version and source details, switching the package call from haskellPackages to haskell.packages.ghc912, and removing a patch that is no longer needed.

### Reviewed Changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File                                                      | Description                                                   |
| --------------------------------------------------------- | ------------------------------------------------------------- |
| pkgs/by-name/oa/oama/package.nix                           | Updated to reference haskell.packages.ghc912 and removed patch reference |
| pkgs/by-name/oa/oama/generated-package.nix                  | Updated version, revision, and sha256 for the new release       |
| pkgs/by-name/oa/oama/0001-Downgrade-cabal-version-for-ghc-9.6-compat.patch | Removed obsolete patch file                                       |

Comments suppressed due to low confidence (1)
**pkgs/by-name/oa/oama/package.nix:10**
* There appears to be a spelling inconsistency in the description. Consider changing 'MAnager' to 'Manager'.
```
description = "OAuth credential MAnager";
```
