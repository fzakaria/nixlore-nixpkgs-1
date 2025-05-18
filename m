From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_17: 17.4.5 -> 17.4.8; teleport_16: 16.5.3 -> 16.5.8
Date: Sun, 18 May 2025 13:40:18 +0000
Message-ID: <401973.c2888996794@nixpkgs.nixlore.dev>
In-Reply-To: <401973@nixpkgs.nixlore.dev>
References: <401973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401973#issuecomment-2888996794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401973-to-release-24.11 origin/release-24.11
cd .worktree/backport-401973-to-release-24.11
git switch --create backport-401973-to-release-24.11
git cherry-pick -x 9a0eed76cdda7229754585166cbf90ead4ef2065 1cbe1100b0217d3202deff8369c53f91ee48edfd
```
