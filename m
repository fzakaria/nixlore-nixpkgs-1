From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: 0.9.3.7 -> 0.9.3.9
Date: Sat, 08 Jun 2024 10:09:50 +0000
Message-ID: <317991.c2155960155@nixpkgs.nixlore.dev>
In-Reply-To: <317991@nixpkgs.nixlore.dev>
References: <317991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317991#issuecomment-2155960155
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-317991-to-release-23.11 origin/release-23.11
cd .worktree/backport-317991-to-release-23.11
git switch --create backport-317991-to-release-23.11
git cherry-pick -x 3b53fac0206781580718215362ebf045dde4d709
```
