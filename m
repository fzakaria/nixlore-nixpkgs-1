From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pt2-clone: fix NixOS test failure due to whitespace in icon name
Date: Thu, 11 Jul 2024 09:56:00 +0000
Message-ID: <326267.c2222515785@nixpkgs.nixlore.dev>
In-Reply-To: <326267@nixpkgs.nixlore.dev>
References: <326267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326267#issuecomment-2222515785
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326267-to-release-24.05 origin/release-24.05
cd .worktree/backport-326267-to-release-24.05
git switch --create backport-326267-to-release-24.05
git cherry-pick -x 6ac1f552bae09bbf4c19eccf47583a58cc2738bd
```
