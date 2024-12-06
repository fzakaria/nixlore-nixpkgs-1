From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garnet: 1.0.39 -> 1.0.46
Date: Fri, 06 Dec 2024 14:34:19 +0000
Message-ID: <361658.c2523383716@nixpkgs.nixlore.dev>
In-Reply-To: <361658@nixpkgs.nixlore.dev>
References: <361658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361658#issuecomment-2523383716
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361658-to-release-24.11 origin/release-24.11
cd .worktree/backport-361658-to-release-24.11
git switch --create backport-361658-to-release-24.11
git cherry-pick -x b810247f0aa89db4e75852c2074d98c40ef56c6b
```
