From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 1.9.8 -> 1.9.9
Date: Thu, 15 May 2025 09:59:26 +0000
Message-ID: <402865.c2883254696@nixpkgs.nixlore.dev>
In-Reply-To: <402865@nixpkgs.nixlore.dev>
References: <402865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402865#issuecomment-2883254696
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-402865-to-release-24.11 origin/release-24.11
cd .worktree/backport-402865-to-release-24.11
git switch --create backport-402865-to-release-24.11
git cherry-pick -x f5c221fe72d34320c2b14381ec009d5c0e4ae27b
```
