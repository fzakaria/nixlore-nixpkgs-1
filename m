From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_25: fix cli hash for 25.0.6
Date: Fri, 09 Aug 2024 12:11:53 +0000
Message-ID: <332969.c2277807047@nixpkgs.nixlore.dev>
In-Reply-To: <332969@nixpkgs.nixlore.dev>
References: <332969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332969#issuecomment-2277807047
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332969-to-release-24.05 origin/release-24.05
cd .worktree/backport-332969-to-release-24.05
git switch --create backport-332969-to-release-24.05
git cherry-pick -x 5797eda8d8030a34ea3f6423e6ea9c21ea0fa3b9
```
