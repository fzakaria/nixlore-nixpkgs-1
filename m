From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: remove link to adult content
Date: Mon, 04 Mar 2024 15:52:43 +0000
Message-ID: <289418.c1976898945@nixpkgs.nixlore.dev>
In-Reply-To: <289418@nixpkgs.nixlore.dev>
References: <289418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289418#issuecomment-1976898945
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289418-to-release-23.11 origin/release-23.11
cd .worktree/backport-289418-to-release-23.11
git switch --create backport-289418-to-release-23.11
git cherry-pick -x a4e65371a6838c7b2dcac6d1e312117d948c6c3a d7cfbcb37a3206335e9c0f273434f0b3661cafc2
```
