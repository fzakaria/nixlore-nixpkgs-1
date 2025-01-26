From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.2.2 -> 3.3.2
Date: Sun, 26 Jan 2025 14:44:29 +0000
Message-ID: <374167.c2614453649@nixpkgs.nixlore.dev>
In-Reply-To: <374167@nixpkgs.nixlore.dev>
References: <374167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374167#issuecomment-2614453649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374167-to-release-24.11 origin/release-24.11
cd .worktree/backport-374167-to-release-24.11
git switch --create backport-374167-to-release-24.11
git cherry-pick -x 2d8574f5ed16d3d6bdfdcbba2d674a14961ccd26
```
