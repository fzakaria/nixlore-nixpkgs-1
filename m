From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fix some more `sourceRoot`s
Date: Wed, 19 Mar 2025 13:46:11 +0000
Message-ID: <391287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391287
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation of #248528 with more things that were since discovered to be broken with non-default values of `config.fetchedSourceNameDefault` of #49862.

I.e. this replaces more references to `fetchzip`'s "source" in `sourceRoot` package attribute with `src.name` and similar.

Should be a noop (up to some tiny changes causing micro-rebuilds).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391287
base-commit: 772faea31c6864247264f63678e366cd43372870
