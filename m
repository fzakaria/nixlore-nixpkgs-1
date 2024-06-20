From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] `lib`: Re-export expected builtins
Date: Thu, 20 Jun 2024 16:17:09 +0000
Message-ID: <321283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321283
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I've been annoyed for too long about these builtins not being available under `lib.*`! This adds:
- `lib.map` (previously only under `lib.lists`, `builtins` and in the default scope)
- `lib.intersectAttrs` and `lib.attrsets.intersectAttrs` (previously only under `builtins`)
- `lib.removeAttrs` (previously only under `lib.attrsets` and `builtins`)
- `lib.match` (previously only under `lib.strings` and `builtins`)
- `lib.split` (previously only under `lib.strings` and `builtins`)

Ping @roberth

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/321283
base-commit: f16ae124e8ff2798662bd4a25a5260d410f5c16e
