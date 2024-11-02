From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kcl: 0.10.0 -> 0.10.9
Date: Sat, 02 Nov 2024 12:35:14 +0000
Message-ID: <353108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353108
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kcl: 0.10.0 -> 0.10.7

Release: https://github.com/kcl-lang/cli/releases/tag/v0.10.7

- unpin go version
- order by phases/alphabetical order
- add `meta.changelog`
- remove nested `with` in meta
- add partial fix for cross-compiling
- mark cross-compiling as broken
- replace `lib.optional` (single item) with `lib.optionals` (multiple items)
- add nix update script
- refactor install shell completion
- nixfmt

Note: Tried to add a version test but had issues, will consider another time.

CC @selfuryon @peefy

## Status

This PR is ready for review/merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/353108
base-commit: de80afd0e3b07e060d3b6d60402e854edffeb33b
