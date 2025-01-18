From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mollysocket: 1.5.5 -> 1.6.0
Date: Sat, 18 Jan 2025 19:51:24 +0000
Message-ID: <374417.c2599856227@nixpkgs.nixlore.dev>
In-Reply-To: <374417@nixpkgs.nixlore.dev>
References: <374417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374417#issuecomment-2599856227
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374417-to-release-24.11 origin/release-24.11
cd .worktree/backport-374417-to-release-24.11
git switch --create backport-374417-to-release-24.11
git cherry-pick -x 3c4b2516c35b8375c9be30f5beb187955727fe14
```
