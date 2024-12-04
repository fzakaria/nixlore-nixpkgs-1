From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312: 3.12.7 -> 3.12.8
Date: Wed, 04 Dec 2024 18:44:50 +0000
Message-ID: <361740.c2518260365@nixpkgs.nixlore.dev>
In-Reply-To: <361740@nixpkgs.nixlore.dev>
References: <361740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361740#issuecomment-2518260365
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-361740-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-361740-to-staging-24.05
git switch --create backport-361740-to-staging-24.05
git cherry-pick -x 97365475dfce3753756119906c07bdbae55cbd79
```
