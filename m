From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OWNERS: remove ehmry
Date: Mon, 12 May 2025 21:54:25 +0000
Message-ID: <406586.c2874291520@nixpkgs.nixlore.dev>
In-Reply-To: <406586@nixpkgs.nixlore.dev>
References: <406586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406586#issuecomment-2874291520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406586-to-release-24.11 origin/release-24.11
cd .worktree/backport-406586-to-release-24.11
git switch --create backport-406586-to-release-24.11
git cherry-pick -x 940c27de00491c11276347af1c8c09c276fafcb4
```
