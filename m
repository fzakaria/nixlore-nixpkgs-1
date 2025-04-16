From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 16 Apr 2025 12:21:15 +0000
Message-ID: <373107.c2809411793@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2809411793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373107-to-release-24.11 origin/release-24.11
cd .worktree/backport-373107-to-release-24.11
git switch --create backport-373107-to-release-24.11
git cherry-pick -x ace099220780e4968b74641c24b85c0ae880e670 84aa2c4d8e51ce0e3d5080702cc3d538fb72930e e2d963b9f681f6068704c28ac8babb1ae8276427
```
