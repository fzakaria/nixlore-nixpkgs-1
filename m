From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-115-unwrapped: drop
Date: Sun, 13 Oct 2024 20:02:42 +0000
Message-ID: <348318.c2409106491@nixpkgs.nixlore.dev>
In-Reply-To: <348318@nixpkgs.nixlore.dev>
References: <348318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348318#issuecomment-2409106491
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348318-to-release-24.05 origin/release-24.05
cd .worktree/backport-348318-to-release-24.05
git switch --create backport-348318-to-release-24.05
git cherry-pick -x 4ac131ac49173049a06da68605bae17af6d98510
```
