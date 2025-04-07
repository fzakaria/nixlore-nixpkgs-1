From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.16-2025.3.18 -> 3.2.16-2025.4.1
Date: Mon, 07 Apr 2025 11:27:46 +0000
Message-ID: <396537.c2782997208@nixpkgs.nixlore.dev>
In-Reply-To: <396537@nixpkgs.nixlore.dev>
References: <396537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396537#issuecomment-2782997208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-396537-to-release-24.11 origin/release-24.11
cd .worktree/backport-396537-to-release-24.11
git switch --create backport-396537-to-release-24.11
git cherry-pick -x c186ef8dbff7f583da22b2a9f2766088335a5741
```
