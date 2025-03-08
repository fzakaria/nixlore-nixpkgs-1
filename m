From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 7.1 -> 7.1.1
Date: Sat, 08 Mar 2025 05:36:45 +0000
Message-ID: <386577.c2708040164@nixpkgs.nixlore.dev>
In-Reply-To: <386577@nixpkgs.nixlore.dev>
References: <386577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386577#issuecomment-2708040164
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-386577-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-386577-to-staging-24.11
git switch --create backport-386577-to-staging-24.11
git cherry-pick -x 77050724f56df3927b31d94d50a5308021ea9eca
```
