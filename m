From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/editorconfig.editorconfig-checker: 2.4.0 -> 3.2.0
Date: Wed, 07 May 2025 22:57:08 +0000
Message-ID: <404980.c2860636156@nixpkgs.nixlore.dev>
In-Reply-To: <404980@nixpkgs.nixlore.dev>
References: <404980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404980#issuecomment-2860636156
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404980-to-release-24.11 origin/release-24.11
cd .worktree/backport-404980-to-release-24.11
git switch --create backport-404980-to-release-24.11
git cherry-pick -x 0245105e541d86179775f8d5d07bb144dfda435a c8d2eca963370b84f8a5cbc8e11628f1f0602876 f2a9d17b7a4e1941750d24b50ac6c08a10e3e3ef 5d14516619b4356bbffb95b5f31a59462fe9a6ad a70d047c15924eb72388dd35b2826e34c3f69872
```
