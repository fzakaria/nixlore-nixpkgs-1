From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dublin-traceroute: 0.4.2-unstable-2023-04-12 -> 0.4.2-unstable-2024-01-09
Date: Tue, 30 Jan 2024 23:44:03 +0000
Message-ID: <281978.c1918100419@nixpkgs.nixlore.dev>
In-Reply-To: <281978@nixpkgs.nixlore.dev>
References: <281978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281978#issuecomment-1918100419
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281978-to-release-23.11 origin/release-23.11
cd .worktree/backport-281978-to-release-23.11
git switch --create backport-281978-to-release-23.11
git cherry-pick -x 805064fd44f99b88a6d167c8e64248ed5dff3125
```
