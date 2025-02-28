From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.8.0 -> 23.9.0
Date: Fri, 28 Feb 2025 06:51:37 +0000
Message-ID: <385308.c2689873399@nixpkgs.nixlore.dev>
In-Reply-To: <385308@nixpkgs.nixlore.dev>
References: <385308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385308#issuecomment-2689873399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-385308-to-release-24.11 origin/release-24.11
cd .worktree/backport-385308-to-release-24.11
git switch --create backport-385308-to-release-24.11
git cherry-pick -x 84442eb8856e8539bfc0f40a37e2262e922a3f76
```
