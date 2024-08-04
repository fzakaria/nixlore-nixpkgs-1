From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.3.3 -> 0.3.4
Date: Sun, 04 Aug 2024 19:58:11 +0000
Message-ID: <331817.c2267651751@nixpkgs.nixlore.dev>
In-Reply-To: <331817@nixpkgs.nixlore.dev>
References: <331817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331817#issuecomment-2267651751
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331817-to-release-24.05 origin/release-24.05
cd .worktree/backport-331817-to-release-24.05
git switch --create backport-331817-to-release-24.05
git cherry-pick -x 72f35a0af42576b936942c82b93fb47fe6ad6560
```
