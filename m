From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Tue, 07 Nov 2023 00:06:45 +0000
Message-ID: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Another split-off from https://github.com/NixOS/nixpkgs/pull/222981, motivated by @alyssais [comment describing a use case](https://github.com/NixOS/nixpkgs/pull/261732#issuecomment-1793663312). This PR adds a new function to `lib.fileset`:

- `lib.fileset.maybeMissing :: Path -> FileSet`: Create a file set from a path that may or may not exist.
  ```nix
  lib.fileset.maybeMissing ./generated.o
  ```


An alternative is https://github.com/NixOS/nixpkgs/pull/267091, but we decided against that

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Tests
- [x] Documentation
- [x] Update related documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265964
base-commit: ba1a718f343b934a5285ca12853a2df41d72465b
