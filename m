From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 550.120 -> 550.127.05
Date: Thu, 31 Oct 2024 17:40:40 +0000
Message-ID: <350529.c2450462376@nixpkgs.nixlore.dev>
In-Reply-To: <350529@nixpkgs.nixlore.dev>
References: <350529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350529#issuecomment-2450462376
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350529-to-release-24.05 origin/release-24.05
cd .worktree/backport-350529-to-release-24.05
git switch --create backport-350529-to-release-24.05
git cherry-pick -x 00c33287da82dd1b443941a6d6b0b749b97a8a24
```
