From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add johnrtitor
Date: Sat, 11 May 2024 02:08:50 +0000
Message-ID: <302641.c2105454997@nixpkgs.nixlore.dev>
In-Reply-To: <302641@nixpkgs.nixlore.dev>
References: <302641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302641#issuecomment-2105454997
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-302641-to-release-23.11 origin/release-23.11
cd .worktree/backport-302641-to-release-23.11
git switch --create backport-302641-to-release-23.11
git cherry-pick -x c5dc9a0758fee085743e775c84cc912b86c3e6ad
```
