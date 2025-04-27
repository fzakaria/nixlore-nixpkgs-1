From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-rpc: 1.3.1 -> 1.3.2
Date: Sun, 27 Apr 2025 13:50:37 +0000
Message-ID: <401611.c2833469742@nixpkgs.nixlore.dev>
In-Reply-To: <401611@nixpkgs.nixlore.dev>
References: <401611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401611#issuecomment-2833469742
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401611-to-release-24.11 origin/release-24.11
cd .worktree/backport-401611-to-release-24.11
git switch --create backport-401611-to-release-24.11
git cherry-pick -x 721bda8b88029df559ade77389852d174f2564c6
```
