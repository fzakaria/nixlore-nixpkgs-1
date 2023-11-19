From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.fileset`: Minor changes
Date: Sun, 19 Nov 2023 15:08:14 +0000
Message-ID: <268520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Originally part of https://github.com/NixOS/nixpkgs/pull/267091, but should be done on its own:

- Make fromSource's missing file error message more consistent with others, and add a test for it
- Indent some function arguments
- Fix an internal type

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Ran the tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268520
base-commit: d3deaacfb475a62ceba63f34672280029ad6c738
