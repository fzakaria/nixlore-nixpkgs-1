From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.18 -> 2.0.20
Date: Sat, 30 Nov 2024 11:24:11 +0000
Message-ID: <349233.c2508928623@nixpkgs.nixlore.dev>
In-Reply-To: <349233@nixpkgs.nixlore.dev>
References: <349233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349233#issuecomment-2508928623
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349233-to-release-24.05 origin/release-24.05
cd .worktree/backport-349233-to-release-24.05
git switch --create backport-349233-to-release-24.05
git cherry-pick -x bff96234a226ba495083176ebc3edded0698728b
```
