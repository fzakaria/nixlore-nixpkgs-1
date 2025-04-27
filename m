From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 117.0.5408.197 -> 118.0.5461.60
Date: Sun, 27 Apr 2025 12:46:09 +0000
Message-ID: <398887.c2833442080@nixpkgs.nixlore.dev>
In-Reply-To: <398887@nixpkgs.nixlore.dev>
References: <398887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398887#issuecomment-2833442080
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398887-to-release-24.11 origin/release-24.11
cd .worktree/backport-398887-to-release-24.11
git switch --create backport-398887-to-release-24.11
git cherry-pick -x 57d0c78b236b269f9985510c56f4c2c00d5054c8
```
