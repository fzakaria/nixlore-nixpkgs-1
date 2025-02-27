From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.8.2 -> 17.9.1
Date: Thu, 27 Feb 2025 07:38:53 +0000
Message-ID: <383916.c2687142019@nixpkgs.nixlore.dev>
In-Reply-To: <383916@nixpkgs.nixlore.dev>
References: <383916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383916#issuecomment-2687142019
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383916-to-release-24.11 origin/release-24.11
cd .worktree/backport-383916-to-release-24.11
git switch --create backport-383916-to-release-24.11
git cherry-pick -x 20e0c9d8ef27bb3ed078902badb37e53beb090d0
```
