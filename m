From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: Darwin cross-compiler build fixes
Date: Sun, 03 Dec 2023 08:54:27 +0000
Message-ID: <271787.c1837413796@nixpkgs.nixlore.dev>
In-Reply-To: <271787@nixpkgs.nixlore.dev>
References: <271787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271787#issuecomment-1837413796
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271787-to-release-23.11 origin/release-23.11
cd .worktree/backport-271787-to-release-23.11
git switch --create backport-271787-to-release-23.11
git cherry-pick -x db20831951cebae92b8e630b61bf5ca3c1bdad11 fe27958aed65ac531732544dd6a8b9c20da4d813 4a538d6b3df931c87fb38b14fa1d0038d39f45e5 f2a7764cab5799d2a68e6771679780303b5b3afa
```
