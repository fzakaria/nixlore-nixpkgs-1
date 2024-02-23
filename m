From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels updates for 2024-02-23
Date: Fri, 23 Feb 2024 10:03:29 +0000
Message-ID: <290827.c1961041790@nixpkgs.nixlore.dev>
In-Reply-To: <290827@nixpkgs.nixlore.dev>
References: <290827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290827#issuecomment-1961041790
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290827-to-release-23.11 origin/release-23.11
cd .worktree/backport-290827-to-release-23.11
git switch --create backport-290827-to-release-23.11
git cherry-pick -x 1457e5ad23ee3a9790549c0c82ac186bf4d97c6f 14134feea90bbde6a386c92e36bf24544184d84d daa05b7282e74d8290a12fe0ddeaf46f2bf5fb7a 11926f332aa44a2e2b06687432194a2ab1209898 509e1ab3c9493d73d45b078c270f361935f50419 c97c6664fb920011f3f68bc6fbd4642a64126f6e 9d65642461c75627dd574301b4df6a26c6bb34c1
```
