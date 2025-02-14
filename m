From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.2.1 -> 10.4.0
Date: Fri, 14 Feb 2025 08:47:37 +0000
Message-ID: <381029.c2658632599@nixpkgs.nixlore.dev>
In-Reply-To: <381029@nixpkgs.nixlore.dev>
References: <381029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381029#issuecomment-2658632599
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381029-to-release-24.11 origin/release-24.11
cd .worktree/backport-381029-to-release-24.11
git switch --create backport-381029-to-release-24.11
git cherry-pick -x 58b0a792df715f67f743b647d691061e1f242eb3
```
