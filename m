From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.youtube: 7.1.1.6 -> 7.2.0.1
Date: Thu, 22 May 2025 10:26:28 +0000
Message-ID: <408725.c2900703557@nixpkgs.nixlore.dev>
In-Reply-To: <408725@nixpkgs.nixlore.dev>
References: <408725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408725#issuecomment-2900703557
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408725-to-release-24.11 origin/release-24.11
cd .worktree/backport-408725-to-release-24.11
git switch --create backport-408725-to-release-24.11
git cherry-pick -x 6957c41b05b4effd7218d3f5a6d2af6702097c89
```
