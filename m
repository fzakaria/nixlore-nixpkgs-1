From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.23.16 -> 0.23.17
Date: Sat, 08 Mar 2025 07:54:44 +0000
Message-ID: <388008.c2708105075@nixpkgs.nixlore.dev>
In-Reply-To: <388008@nixpkgs.nixlore.dev>
References: <388008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388008#issuecomment-2708105075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388008-to-release-24.11 origin/release-24.11
cd .worktree/backport-388008-to-release-24.11
git switch --create backport-388008-to-release-24.11
git cherry-pick -x 3e14bab7b48da4375863981e6d4d9377165e7235
```
