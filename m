From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.4 -> 2.0.5
Date: Tue, 04 Feb 2025 10:18:28 +0000
Message-ID: <379099.c2633459408@nixpkgs.nixlore.dev>
In-Reply-To: <379099@nixpkgs.nixlore.dev>
References: <379099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379099#issuecomment-2633459408
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379099-to-release-24.11 origin/release-24.11
cd .worktree/backport-379099-to-release-24.11
git switch --create backport-379099-to-release-24.11
git cherry-pick -x df3b3bcc8bee9eda0b63e830a38aceaeb9446204
```
