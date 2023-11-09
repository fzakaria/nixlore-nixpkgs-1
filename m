From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] root5: Fix build
Date: Thu, 09 Nov 2023 18:09:07 +0000
Message-ID: <266512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266512
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes root5, fixing the builds for applgrid, apfelgrid and xfitter

Done during [Nix Hour 51](https://www.youtube.com/watch?v=90BEKi4Iz8U&list=PLyzwHTVJlRc8yjlx4VR4LU5A5O44og9in&index=1&pp=iAQB), for ZHF https://github.com/NixOS/nixpkgs/issues/265948

See also https://github.com/NixOS/nixpkgs/pull/266538 for dropping root5

## Things done

- [x] Built successfully for all commits on x86_64-linux:
  - [x] root5
  - [x] applgrid
  - [x] apfelgrid
  - [x] xfitter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266512
base-commit: c20ad5d379dfc0b5c54cc1e0efa12eaaada9c091
