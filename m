From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: 0.3.5-unstable-2024-12-27 -> 0.4.0
Date: Tue, 11 Mar 2025 17:21:23 +0000
Message-ID: <387652.c2715138346@nixpkgs.nixlore.dev>
In-Reply-To: <387652@nixpkgs.nixlore.dev>
References: <387652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387652#issuecomment-2715138346
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387652-to-release-24.11 origin/release-24.11
cd .worktree/backport-387652-to-release-24.11
git switch --create backport-387652-to-release-24.11
git cherry-pick -x b0d5f62f8b4c14eaf48acf460c2ba0447ad10bfd
```
