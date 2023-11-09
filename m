From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] root5: drop
Date: Thu, 09 Nov 2023 21:59:19 +0000
Message-ID: <266538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266538
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Makes all packages still using root 5 use the default version instead (6).

Originally part of https://github.com/NixOS/nixpkgs/pull/266512, but now split off since @veprbl had concerns about applgrid working correctlry with root 6.

## Things done

- [x] Built successfully on x86_64-linux:
  - [x] applgrid
  - [x] apfelgrid
  - [x] xfitter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266538
base-commit: c20ad5d379dfc0b5c54cc1e0efa12eaaada9c091
