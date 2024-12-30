From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: avoid ac_cv_av_copy check to fix cross building
Date: Mon, 30 Dec 2024 03:03:39 +0000
Message-ID: <357235.c2564977898@nixpkgs.nixlore.dev>
In-Reply-To: <357235@nixpkgs.nixlore.dev>
References: <357235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357235#issuecomment-2564977898
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357235-to-release-24.11 origin/release-24.11
cd .worktree/backport-357235-to-release-24.11
git switch --create backport-357235-to-release-24.11
git cherry-pick -x 7322145b03415901e7bae78f770b141ec8c533b8
```
