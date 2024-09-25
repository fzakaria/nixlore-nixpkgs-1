From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix typo that breaks services.nfs.settings
Date: Wed, 25 Sep 2024 17:34:09 +0000
Message-ID: <342200.c2374740958@nixpkgs.nixlore.dev>
In-Reply-To: <342200@nixpkgs.nixlore.dev>
References: <342200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342200#issuecomment-2374740958
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342200-to-release-24.05 origin/release-24.05
cd .worktree/backport-342200-to-release-24.05
git switch --create backport-342200-to-release-24.05
git cherry-pick -x 448240f6e2714834d0d5ecd83d82d3ae41188535
```
