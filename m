From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: 3.20.0 -> 3.22.0
Date: Fri, 15 Dec 2023 22:40:20 +0000
Message-ID: <273660.c1858574159@nixpkgs.nixlore.dev>
In-Reply-To: <273660@nixpkgs.nixlore.dev>
References: <273660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273660#issuecomment-1858574159
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273660-to-release-23.11 origin/release-23.11
cd .worktree/backport-273660-to-release-23.11
git switch --create backport-273660-to-release-23.11
git cherry-pick -x b93b449f792e74f79e4b7baa80f35b611b18c151
```
