From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 0.14.1 -> 0.16.0
Date: Mon, 12 May 2025 19:52:44 +0000
Message-ID: <401524.c2873807699@nixpkgs.nixlore.dev>
In-Reply-To: <401524@nixpkgs.nixlore.dev>
References: <401524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401524#issuecomment-2873807699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401524-to-release-24.11 origin/release-24.11
cd .worktree/backport-401524-to-release-24.11
git switch --create backport-401524-to-release-24.11
git cherry-pick -x f606bbe42a2f3855165150cb2db6f0f35621c2c0
```
