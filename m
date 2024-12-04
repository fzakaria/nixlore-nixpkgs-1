From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: use rustPlatform.bindgenHook
Date: Wed, 04 Dec 2024 15:03:05 +0000
Message-ID: <360427.c2517689249@nixpkgs.nixlore.dev>
In-Reply-To: <360427@nixpkgs.nixlore.dev>
References: <360427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360427#issuecomment-2517689249
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360427-to-release-24.11 origin/release-24.11
cd .worktree/backport-360427-to-release-24.11
git switch --create backport-360427-to-release-24.11
git cherry-pick -x 0ff027e0aebfc60db4a984dc7f2d2e760906d74d b20782310e89b55f4b11e2471b261fe7df64fdc0 c56b3749469d9e3de67307ab048c358b2de99d59 b88f9fe294723f9b111c9b949d419f56a776b433 f9b5b1f98c36b5a44a2ac0d2bf9c4df096b3a9f4 bbd2561c7fe75915afb5791acf184cd801451f8e 52614866fd27628245f961fedcc1e963316537da 682cf788e1c70474ea4e15caa87951ea367fcd69 f826c0aafaea04387c9dee913149aff5801b479b 1a827e70dc1bf6a86d63893e858a0c8a3e5ee657 23a60b0966dddc90f5b8610efc63055360ae1a94 3c352ba05186f705a27c641d73e7a23f4583d271
```
