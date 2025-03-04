From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: 2.03.30 -> 2.03.31
Date: Tue, 04 Mar 2025 17:43:05 +0000
Message-ID: <386692.c2698443968@nixpkgs.nixlore.dev>
In-Reply-To: <386692@nixpkgs.nixlore.dev>
References: <386692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386692#issuecomment-2698443968
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-386692-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-386692-to-staging-24.11
git switch --create backport-386692-to-staging-24.11
git cherry-pick -x 2d3ce0de8979d55b447c8d455ccd7e6fe119ef5c
```
