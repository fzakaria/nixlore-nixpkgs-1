From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mattermost:_9.5.5_=E2=86=92_9.5.6?=
Date: Fri, 07 Jun 2024 07:02:21 +0000
Message-ID: <317284.c2154219030@nixpkgs.nixlore.dev>
In-Reply-To: <317284@nixpkgs.nixlore.dev>
References: <317284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317284#issuecomment-2154219030
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-317284-to-release-24.05 origin/release-24.05
cd .worktree/backport-317284-to-release-24.05
git switch --create backport-317284-to-release-24.05
git cherry-pick -x 8f596b058501f45e0b0650d741faf63a42debacd
```
