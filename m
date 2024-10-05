From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.el_GR: init at 6.3.0.4
Date: Sat, 05 Oct 2024 12:07:17 +0000
Message-ID: <306576.c2395035046@nixpkgs.nixlore.dev>
In-Reply-To: <306576@nixpkgs.nixlore.dev>
References: <306576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306576#issuecomment-2395035046
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-306576-to-release-24.05 origin/release-24.05
cd .worktree/backport-306576-to-release-24.05
git switch --create backport-306576-to-release-24.05
git cherry-pick -x 02a5f6fc603f60ad28b3c140f9f54cf161e7572c
```
