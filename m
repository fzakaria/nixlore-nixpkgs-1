From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdevctl: fix script dir location
Date: Mon, 24 Feb 2025 09:47:25 +0000
Message-ID: <383111.c2677893299@nixpkgs.nixlore.dev>
In-Reply-To: <383111@nixpkgs.nixlore.dev>
References: <383111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383111#issuecomment-2677893299
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383111-to-release-24.11 origin/release-24.11
cd .worktree/backport-383111-to-release-24.11
git switch --create backport-383111-to-release-24.11
git cherry-pick -x a3fff1098b16176c3524441265d3a7fedf9b8004
```
