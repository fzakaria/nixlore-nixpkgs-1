From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.3.10 -> 0.3.11
Date: Tue, 01 Jul 2025 13:40:52 +0000
Message-ID: <421483.c3024077233@nixpkgs.nixlore.dev>
In-Reply-To: <421483@nixpkgs.nixlore.dev>
References: <421483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421483#issuecomment-3024077233
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421483-to-release-25.05 origin/release-25.05
cd .worktree/backport-421483-to-release-25.05
git switch --create backport-421483-to-release-25.05
git cherry-pick -x c67bc3f79221871fdff20d9a76bbd8f28d3fe0a1
```
