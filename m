From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: drop unused args, refactor darwin sdks
Date: Thu, 21 Nov 2024 18:05:36 +0000
Message-ID: <349052.c2491927654@nixpkgs.nixlore.dev>
In-Reply-To: <349052@nixpkgs.nixlore.dev>
References: <349052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349052#issuecomment-2491927654
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349052-to-release-24.05 origin/release-24.05
cd .worktree/backport-349052-to-release-24.05
git switch --create backport-349052-to-release-24.05
git cherry-pick -x 6e9650ad5000290fc439e072b022cf44dca341a7 466d4657464a62b8da2df28715918c5f9e66f7ac 30a3b42239b001ec62ef6f5d97e44304543edb68 bccff63bbbb1a7746120e2ecc211b4289ecfabd3 d626241e242fd883d0cd1e4da950479cf371ba0c
```
