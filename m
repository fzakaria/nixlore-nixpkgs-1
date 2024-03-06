From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-dns: 3.3.4 -> 3.3.5
Date: Wed, 06 Mar 2024 14:29:56 +0000
Message-ID: <293693.c1980997839@nixpkgs.nixlore.dev>
In-Reply-To: <293693@nixpkgs.nixlore.dev>
References: <293693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293693#issuecomment-1980997839
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-293693-to-release-23.11 origin/release-23.11
cd .worktree/backport-293693-to-release-23.11
git switch --create backport-293693-to-release-23.11
git cherry-pick -x fb45e89a6e1bb28f0567579e5c5ae493942c917c 4fc217de2f91556e50b22d0e1c9cde260dce6a2e 34d1238e34650f1db15b64a55e50a3cd1020e1d5
```
