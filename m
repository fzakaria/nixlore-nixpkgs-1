From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: 0.15.4 -> 0.15.5
Date: Mon, 25 Aug 2025 03:04:19 +0000
Message-ID: <423030.c3218681601@nixpkgs.nixlore.dev>
In-Reply-To: <423030@nixpkgs.nixlore.dev>
References: <423030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423030#issuecomment-3218681601
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-423030-to-release-25.05 origin/release-25.05
cd .worktree/backport-423030-to-release-25.05
git switch --create backport-423030-to-release-25.05
git cherry-pick -x 46c200918653d3201255ebed2649acc0da507fda
```
