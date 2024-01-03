From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdrop: 0.2.4 -> 0.3.0
Date: Wed, 03 Jan 2024 10:45:22 +0000
Message-ID: <277499.c1875168428@nixpkgs.nixlore.dev>
In-Reply-To: <277499@nixpkgs.nixlore.dev>
References: <277499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277499#issuecomment-1875168428
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277499-to-release-23.11 origin/release-23.11
cd .worktree/backport-277499-to-release-23.11
git switch --create backport-277499-to-release-23.11
git cherry-pick -x 013b3f32abd78bac9e3eaefc0233b75ffe396bca
```
