From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tail-tray: 0.2.17 -> 0.2.18
Date: Mon, 24 Mar 2025 20:02:23 +0000
Message-ID: <391510.c2749260183@nixpkgs.nixlore.dev>
In-Reply-To: <391510@nixpkgs.nixlore.dev>
References: <391510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391510#issuecomment-2749260183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391510-to-release-24.11 origin/release-24.11
cd .worktree/backport-391510-to-release-24.11
git switch --create backport-391510-to-release-24.11
git cherry-pick -x 59612b8e0a09069087d47a77f49296380b0ac8bf
```
