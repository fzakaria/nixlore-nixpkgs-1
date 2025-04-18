From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.10.1 -> 3.10.2
Date: Fri, 18 Apr 2025 18:51:43 +0000
Message-ID: <399580.c2816020568@nixpkgs.nixlore.dev>
In-Reply-To: <399580@nixpkgs.nixlore.dev>
References: <399580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399580#issuecomment-2816020568
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399580-to-release-24.11 origin/release-24.11
cd .worktree/backport-399580-to-release-24.11
git switch --create backport-399580-to-release-24.11
git cherry-pick -x e54791e9186528274edc5264c8d8cfe580d0ea68
```
