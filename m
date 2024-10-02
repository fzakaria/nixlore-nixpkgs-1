From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_23: 1.23.1 -> 1.23.2, go_1_22: 1.22.7 -> 1.22.8
Date: Wed, 02 Oct 2024 07:35:26 +0000
Message-ID: <345737.c2387813959@nixpkgs.nixlore.dev>
In-Reply-To: <345737@nixpkgs.nixlore.dev>
References: <345737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345737#issuecomment-2387813959
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-345737-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-345737-to-staging-24.05
git switch --create backport-345737-to-staging-24.05
git cherry-pick -x c76b3450203cd65615c65a84a2dddf79aa17a552 5c95fb43401bd1425031b8110d75cb9459512fee
```
