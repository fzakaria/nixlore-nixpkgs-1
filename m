From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_6_13: init
Date: Mon, 20 Jan 2025 07:21:21 +0000
Message-ID: <375250.c2601605670@nixpkgs.nixlore.dev>
In-Reply-To: <375250@nixpkgs.nixlore.dev>
References: <375250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375250#issuecomment-2601605670
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375250-to-release-24.11 origin/release-24.11
cd .worktree/backport-375250-to-release-24.11
git switch --create backport-375250-to-release-24.11
git cherry-pick -x d7356a72a6ecb1bca16317402854c698e0a14ad5 e4d3693cd8784f4eccee167a6d2722cec2c1f519 6a580ab6705f535dc83982f84eeb35413dec4f0b
```
