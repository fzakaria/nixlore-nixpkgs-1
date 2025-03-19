From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/sysroot: remove
Date: Wed, 19 Mar 2025 17:22:50 +0000
Message-ID: <378006.c2737470018@nixpkgs.nixlore.dev>
In-Reply-To: <378006@nixpkgs.nixlore.dev>
References: <378006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378006#issuecomment-2737470018
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378006-to-release-24.11 origin/release-24.11
cd .worktree/backport-378006-to-release-24.11
git switch --create backport-378006-to-release-24.11
git cherry-pick -x c8127fc287c344b9578458e69c760e36d4284749
```
