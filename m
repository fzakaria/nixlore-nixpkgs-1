From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 2.11.0 -> 2.12.0
Date: Fri, 11 Oct 2024 15:55:02 +0000
Message-ID: <347717.c2407697145@nixpkgs.nixlore.dev>
In-Reply-To: <347717@nixpkgs.nixlore.dev>
References: <347717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347717#issuecomment-2407697145
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347717-to-release-24.05 origin/release-24.05
cd .worktree/backport-347717-to-release-24.05
git switch --create backport-347717-to-release-24.05
git cherry-pick -x 1b3e3c137a82e9a190ea543b3a4cf13a5e643d1e
```
