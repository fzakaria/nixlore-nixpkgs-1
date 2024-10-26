From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: 0.9.3.11 -> 0.9.3.11.1
Date: Sat, 26 Oct 2024 10:49:17 +0000
Message-ID: <350625.c2439487794@nixpkgs.nixlore.dev>
In-Reply-To: <350625@nixpkgs.nixlore.dev>
References: <350625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350625#issuecomment-2439487794
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350625-to-release-24.05 origin/release-24.05
cd .worktree/backport-350625-to-release-24.05
git switch --create backport-350625-to-release-24.05
git cherry-pick -x c93e398e719021a9ad9da56af1589d23029f3cea
```
