From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indiepass-desktop: init at unstable-2023-05-19
Date: Fri, 08 Dec 2023 08:50:19 +0000
Message-ID: <266345.c1846785893@nixpkgs.nixlore.dev>
In-Reply-To: <266345@nixpkgs.nixlore.dev>
References: <266345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266345#issuecomment-1846785893
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-266345-to-release-23.05 origin/release-23.05
cd .worktree/backport-266345-to-release-23.05
git switch --create backport-266345-to-release-23.05
git cherry-pick -x 0eb84808b9d0b12df65a548d8bb9bc2ea5799660
```
