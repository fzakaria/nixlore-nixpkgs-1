From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rectangle: 0.76 -> 0.77
Date: Thu, 02 May 2024 17:09:00 +0000
Message-ID: <308550.c2091089209@nixpkgs.nixlore.dev>
In-Reply-To: <308550@nixpkgs.nixlore.dev>
References: <308550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308550#issuecomment-2091089209
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-308550-to-release-23.11 origin/release-23.11
cd .worktree/backport-308550-to-release-23.11
git switch --create backport-308550-to-release-23.11
git cherry-pick -x c980864f86473d55b5de97b941fa8f4d11eadf1a
```
