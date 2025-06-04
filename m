From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 140.0b2 -> 140.0b3
Date: Wed, 04 Jun 2025 16:28:31 +0000
Message-ID: <412505.c2940667703@nixpkgs.nixlore.dev>
In-Reply-To: <412505@nixpkgs.nixlore.dev>
References: <412505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412505#issuecomment-2940667703
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412505-to-release-24.11 origin/release-24.11
cd .worktree/backport-412505-to-release-24.11
git switch --create backport-412505-to-release-24.11
git cherry-pick -x aac0debe621f5e6116da84a7e18f871175e64c9c
```
