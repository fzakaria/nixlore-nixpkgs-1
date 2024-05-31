From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{desktop,web}: 1.11.66 -> 1.11.67
Date: Fri, 31 May 2024 15:38:42 +0000
Message-ID: <314027.c2142520335@nixpkgs.nixlore.dev>
In-Reply-To: <314027@nixpkgs.nixlore.dev>
References: <314027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314027#issuecomment-2142520335
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314027-to-release-24.05 origin/release-24.05
cd .worktree/backport-314027-to-release-24.05
git switch --create backport-314027-to-release-24.05
git cherry-pick -x 70a5dd01fe53341daa4451fc74eb617d351d5718
```
