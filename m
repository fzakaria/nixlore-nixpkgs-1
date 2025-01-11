From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.1.4 -> 2.1.5
Date: Sat, 11 Jan 2025 18:15:50 +0000
Message-ID: <372560.c2585363272@nixpkgs.nixlore.dev>
In-Reply-To: <372560@nixpkgs.nixlore.dev>
References: <372560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372560#issuecomment-2585363272
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372560-to-release-24.11 origin/release-24.11
cd .worktree/backport-372560-to-release-24.11
git switch --create backport-372560-to-release-24.11
git cherry-pick -x 58d56529cfabde4a6a11293eb3078dd868d821d2
```
