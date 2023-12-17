From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.34.121 -> 4.35.126
Date: Sun, 17 Dec 2023 14:24:33 +0000
Message-ID: <270440.c1859187153@nixpkgs.nixlore.dev>
In-Reply-To: <270440@nixpkgs.nixlore.dev>
References: <270440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270440#issuecomment-1859187153
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270440-to-release-23.11 origin/release-23.11
cd .worktree/backport-270440-to-release-23.11
git switch --create backport-270440-to-release-23.11
git cherry-pick -x 5075c3f6ec5c40d10ca3c4b5e2ca0353d1ee7fd4
```
