From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Mon, 09 Sep 2024 03:23:23 +0000
Message-ID: <335998.c2337035784@nixpkgs.nixlore.dev>
In-Reply-To: <335998@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#issuecomment-2337035784
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335998-to-release-24.05 origin/release-24.05
cd .worktree/backport-335998-to-release-24.05
git switch --create backport-335998-to-release-24.05
git cherry-pick -x 766b1bc091deead980c5334e3fbf87b59e71ad07
```
