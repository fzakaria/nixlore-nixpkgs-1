From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw88: 0-unstable-2024-07-27 -> 0-unstable-2024-08-22
Date: Sun, 22 Sep 2024 09:50:09 +0000
Message-ID: <342583.c2366440586@nixpkgs.nixlore.dev>
In-Reply-To: <342583@nixpkgs.nixlore.dev>
References: <342583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342583#issuecomment-2366440586
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342583-to-release-24.05 origin/release-24.05
cd .worktree/backport-342583-to-release-24.05
git switch --create backport-342583-to-release-24.05
git cherry-pick -x cba9ec8bc8a2545148bf8ef8af5a2b087c5b1548
```
