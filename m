From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix crashing when settings.json or state.json are read-only
Date: Fri, 27 Dec 2024 01:50:03 +0000
Message-ID: <368221.c2563227191@nixpkgs.nixlore.dev>
In-Reply-To: <368221@nixpkgs.nixlore.dev>
References: <368221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368221#issuecomment-2563227191
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368221-to-release-24.11 origin/release-24.11
cd .worktree/backport-368221-to-release-24.11
git switch --create backport-368221-to-release-24.11
git cherry-pick -x e0e8116c1857d8f66462eff7673bfcc6d0143627
```
