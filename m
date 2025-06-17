From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libXrandr as build input for Emacs
Date: Tue, 17 Jun 2025 05:13:55 +0000
Message-ID: <417001.c2978966117@nixpkgs.nixlore.dev>
In-Reply-To: <417001@nixpkgs.nixlore.dev>
References: <417001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417001#issuecomment-2978966117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-417001-to-release-24.11 origin/release-24.11
cd .worktree/backport-417001-to-release-24.11
git switch --create backport-417001-to-release-24.11
git cherry-pick -x a6edb0a9922c8f717513e7eda223ae0109520a1c
```
