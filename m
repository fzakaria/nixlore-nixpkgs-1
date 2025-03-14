From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update
Date: Fri, 14 Mar 2025 22:13:00 +0000
Message-ID: <389697.c2725888297@nixpkgs.nixlore.dev>
In-Reply-To: <389697@nixpkgs.nixlore.dev>
References: <389697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389697#issuecomment-2725888297
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389697-to-release-24.11 origin/release-24.11
cd .worktree/backport-389697-to-release-24.11
git switch --create backport-389697-to-release-24.11
git cherry-pick -x 7ae50b26949948e6ec910e75af658d4744822117 c9bcddbcd86b42278c51e15f29fb171c3d7a219c 963d449efd8488e792eea26ebe56d56b39116a69
```
