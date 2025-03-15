From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.dulwich: 0.22.7 -> 0.22.8
Date: Sat, 15 Mar 2025 18:20:16 +0000
Message-ID: <387263.c2726909878@nixpkgs.nixlore.dev>
In-Reply-To: <387263@nixpkgs.nixlore.dev>
References: <387263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387263#issuecomment-2726909878
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387263-to-release-24.11 origin/release-24.11
cd .worktree/backport-387263-to-release-24.11
git switch --create backport-387263-to-release-24.11
git cherry-pick -x 30ec69c0dba78166879a2249922059fd0765d618 303cfeaae11e88c84ad26ba9ed2cdfd109e47202
```
