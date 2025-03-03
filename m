From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.11.1 -> 6.12.1
Date: Mon, 03 Mar 2025 16:09:01 +0000
Message-ID: <354655.c2694880031@nixpkgs.nixlore.dev>
In-Reply-To: <354655@nixpkgs.nixlore.dev>
References: <354655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354655#issuecomment-2694880031
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-354655-to-release-24.11 origin/release-24.11
cd .worktree/backport-354655-to-release-24.11
git switch --create backport-354655-to-release-24.11
git cherry-pick -x 80e376ba5c7f09fcf1035cf042cecdfe09deccff
```
