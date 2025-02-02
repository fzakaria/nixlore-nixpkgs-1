From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.6.1 -> 23.7.0
Date: Sun, 02 Feb 2025 20:21:06 +0000
Message-ID: <378075.c2629540793@nixpkgs.nixlore.dev>
In-Reply-To: <378075@nixpkgs.nixlore.dev>
References: <378075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378075#issuecomment-2629540793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378075-to-release-24.11 origin/release-24.11
cd .worktree/backport-378075-to-release-24.11
git switch --create backport-378075-to-release-24.11
git cherry-pick -x 44a3bf7f22f42a0216181c98b80a5e681b2f2133
```
