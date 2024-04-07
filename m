From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dl-librescore: 0.35.1 -> 0.35.7
Date: Sun, 07 Apr 2024 07:16:07 +0000
Message-ID: <301610.c2041346471@nixpkgs.nixlore.dev>
In-Reply-To: <301610@nixpkgs.nixlore.dev>
References: <301610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301610#issuecomment-2041346471
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301610-to-release-23.11 origin/release-23.11
cd .worktree/backport-301610-to-release-23.11
git switch --create backport-301610-to-release-23.11
git cherry-pick -x 904f4b46cd9fda63ff8d67542f5bf08d2657b72f
```
