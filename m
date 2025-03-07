From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.0 -> 19.2.1
Date: Fri, 07 Mar 2025 15:24:55 +0000
Message-ID: <381075.c2706731794@nixpkgs.nixlore.dev>
In-Reply-To: <381075@nixpkgs.nixlore.dev>
References: <381075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381075#issuecomment-2706731794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381075-to-release-24.11 origin/release-24.11
cd .worktree/backport-381075-to-release-24.11
git switch --create backport-381075-to-release-24.11
git cherry-pick -x f2d31558b8d44a6971a9b9b9b104924582d07f9e
```
