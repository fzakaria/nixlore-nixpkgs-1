From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amberol: 2024.2 -> 2025.1
Date: Wed, 02 Apr 2025 09:20:55 +0000
Message-ID: <394952.c2771957076@nixpkgs.nixlore.dev>
In-Reply-To: <394952@nixpkgs.nixlore.dev>
References: <394952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394952#issuecomment-2771957076
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394952-to-release-24.11 origin/release-24.11
cd .worktree/backport-394952-to-release-24.11
git switch --create backport-394952-to-release-24.11
git cherry-pick -x 03ae574dbcd82dcdd0d3a6ad4d9720a791c27d11
```
