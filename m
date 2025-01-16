From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wipe: fix cross-compilation
Date: Thu, 16 Jan 2025 12:46:23 +0000
Message-ID: <373438.c2595524467@nixpkgs.nixlore.dev>
In-Reply-To: <373438@nixpkgs.nixlore.dev>
References: <373438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373438#issuecomment-2595524467
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373438-to-release-24.11 origin/release-24.11
cd .worktree/backport-373438-to-release-24.11
git switch --create backport-373438-to-release-24.11
git cherry-pick -x 72fe607771901908ffea7f69f1cef2c681f770c9 f292fa21d79a410a8d75808fd8a033edd11d8dd9 b4b3c73a946d7e20d7afcaba8e08cef87c4c1412 16238201caa1cb65e68f3dd7bfb0ec1f7152bf9c
```
