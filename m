From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 3.0.3.1 -> 3.0.3.2
Date: Wed, 11 Dec 2024 13:41:23 +0000
Message-ID: <364143.c2536024191@nixpkgs.nixlore.dev>
In-Reply-To: <364143@nixpkgs.nixlore.dev>
References: <364143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364143#issuecomment-2536024191
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364143-to-release-24.11 origin/release-24.11
cd .worktree/backport-364143-to-release-24.11
git switch --create backport-364143-to-release-24.11
git cherry-pick -x de0880c00783fd5c4c89b9152225691ec2127332
```
