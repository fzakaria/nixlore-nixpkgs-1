From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.10.0 -> 3.10.1
Date: Tue, 01 Apr 2025 09:43:24 +0000
Message-ID: <394976.c2768790479@nixpkgs.nixlore.dev>
In-Reply-To: <394976@nixpkgs.nixlore.dev>
References: <394976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394976#issuecomment-2768790479
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394976-to-release-24.11 origin/release-24.11
cd .worktree/backport-394976-to-release-24.11
git switch --create backport-394976-to-release-24.11
git cherry-pick -x 020e865b79339a405f162d1eab73a61f7b01c974
```
