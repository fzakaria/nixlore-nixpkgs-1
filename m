From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: use electron_31
Date: Wed, 28 Aug 2024 14:18:44 +0000
Message-ID: <336655.c2315472083@nixpkgs.nixlore.dev>
In-Reply-To: <336655@nixpkgs.nixlore.dev>
References: <336655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336655#issuecomment-2315472083
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336655-to-release-24.05 origin/release-24.05
cd .worktree/backport-336655-to-release-24.05
git switch --create backport-336655-to-release-24.05
git cherry-pick -x 3d159512d943d3868b393c2050776c01b828daa6
```
