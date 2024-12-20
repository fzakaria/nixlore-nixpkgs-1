From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: String escape fixes
Date: Fri, 20 Dec 2024 19:48:55 +0000
Message-ID: <365186.c2557628518@nixpkgs.nixlore.dev>
In-Reply-To: <365186@nixpkgs.nixlore.dev>
References: <365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365186#issuecomment-2557628518
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365186-to-release-24.11 origin/release-24.11
cd .worktree/backport-365186-to-release-24.11
git switch --create backport-365186-to-release-24.11
git cherry-pick -x 772ad025ecec551be8d09a26514092f5d7b9e740 ac27331127ab250e61442aae10db18aad642bd38 69f9bc37c77029490c81c8813da8c343ed917a9f 62fcc798988975fab297b87345d93919cd6f6389 50a57d5773aeedcca14e98a9d009955a0ce15914 8b344a79c972292d8b5c6426aa90df4bc06f4e9c dfc3657f0f81391b743213794e9f3b1775e1031a 0bf626239109203cd714e740c7bd3dfaa708d00a f9698477df7760f90f40d62a8185abf9da6e58f2 70e7ca4c3dd999edc78ab0ac0785f0eac2b54da3 bd2962950d2ba880bd1f02107ae02e61ecb3a256 6d815298c97fc3ccaef94a166dfa274736fcd0bc e044fed9a9023d457abce3880e7fe99d03be8b6a 160f865b6bc4be9056ff0a6fd853c466aee62c59 515a6a3386fe4b7b7dea97d72f41684d657c8235 591861f2b10f446efb5871d1467b245983b7e829
```
