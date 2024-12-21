From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4186 -> 4189
Date: Sat, 21 Dec 2024 13:43:37 +0000
Message-ID: <367090.c2558126388@nixpkgs.nixlore.dev>
In-Reply-To: <367090@nixpkgs.nixlore.dev>
References: <367090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367090#issuecomment-2558126388
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367090-to-release-24.11 origin/release-24.11
cd .worktree/backport-367090-to-release-24.11
git switch --create backport-367090-to-release-24.11
git cherry-pick -x 198f792808a99235fe2b44b9ebd2964fcc480f8a b12d5b79cb27834add6d149160bac373a1dcab50
```
