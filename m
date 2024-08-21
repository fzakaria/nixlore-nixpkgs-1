From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix relative path in code handling backup
Date: Wed, 21 Aug 2024 06:57:55 +0000
Message-ID: <335881.c2301278702@nixpkgs.nixlore.dev>
In-Reply-To: <335881@nixpkgs.nixlore.dev>
References: <335881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335881#issuecomment-2301278702
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335881-to-release-24.05 origin/release-24.05
cd .worktree/backport-335881-to-release-24.05
git switch --create backport-335881-to-release-24.05
git cherry-pick -x 36a456f157f26e4be15070e4a8101e1da14e61bf
```
