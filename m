From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.plugins: extend update script for source builds
Date: Thu, 09 Jan 2025 14:51:37 +0000
Message-ID: <366290.c2580470566@nixpkgs.nixlore.dev>
In-Reply-To: <366290@nixpkgs.nixlore.dev>
References: <366290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366290#issuecomment-2580470566
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366290-to-release-24.11 origin/release-24.11
cd .worktree/backport-366290-to-release-24.11
git switch --create backport-366290-to-release-24.11
git cherry-pick -x 63e9826972d0912573acd3e35b9d6bd8a36e8804 07bc712b0f13819d31532b30c4118284979a51a2 7fe89a853a1704952d784a961c9be485a46b24cc
```
