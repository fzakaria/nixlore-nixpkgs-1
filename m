From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: 6.8.0 -> 6.8.1, reorganize everything
Date: Mon, 09 Dec 2024 19:22:51 +0000
Message-ID: <361047.c2529171705@nixpkgs.nixlore.dev>
In-Reply-To: <361047@nixpkgs.nixlore.dev>
References: <361047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361047#issuecomment-2529171705
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-361047-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-361047-to-staging-24.11
git switch --create backport-361047-to-staging-24.11
git cherry-pick -x 2873053688b964478727782f2fbc34365bfe93f8 c2d0cf4975e48b0b6c53bd3f3351a4e92e4fddff
```
