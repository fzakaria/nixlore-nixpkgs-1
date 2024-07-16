From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-33 -> 7.1.1-34
Date: Tue, 16 Jul 2024 12:33:29 +0000
Message-ID: <322085.c2230775737@nixpkgs.nixlore.dev>
In-Reply-To: <322085@nixpkgs.nixlore.dev>
References: <322085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322085#issuecomment-2230775737
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322085-to-release-24.05 origin/release-24.05
cd .worktree/backport-322085-to-release-24.05
git switch --create backport-322085-to-release-24.05
git cherry-pick -x aa38b880289b7ae835ba5dd6a8c0247db313499b
```
