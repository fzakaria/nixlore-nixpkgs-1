From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alephone: 1.6.2 -> 1.7
Date: Sun, 10 Dec 2023 09:26:04 +0000
Message-ID: <270671.c1848907330@nixpkgs.nixlore.dev>
In-Reply-To: <270671@nixpkgs.nixlore.dev>
References: <270671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270671#issuecomment-1848907330
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-270671-to-release-23.05 origin/release-23.05
cd .worktree/backport-270671-to-release-23.05
git switch --create backport-270671-to-release-23.05
git cherry-pick -x 5955ebe8b3b79667d7c81fef4514b905f6f93b0e 8a964fa955c65b8577df0734eabc43334452bbbd
```
