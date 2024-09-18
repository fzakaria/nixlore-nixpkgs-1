From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: 5.5.2 -> 5.5.5
Date: Wed, 18 Sep 2024 06:41:05 +0000
Message-ID: <342732.c2357629836@nixpkgs.nixlore.dev>
In-Reply-To: <342732@nixpkgs.nixlore.dev>
References: <342732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342732#issuecomment-2357629836
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342732-to-release-24.05 origin/release-24.05
cd .worktree/backport-342732-to-release-24.05
git switch --create backport-342732-to-release-24.05
git cherry-pick -x 8a251278699b65a18d3a34b8f6bb48eb0e3ecfb0
```
