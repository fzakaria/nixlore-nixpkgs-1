From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.128.0 -> 1.129.0
Date: Fri, 07 Mar 2025 09:20:34 +0000
Message-ID: <387539.c2705938556@nixpkgs.nixlore.dev>
In-Reply-To: <387539@nixpkgs.nixlore.dev>
References: <387539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387539#issuecomment-2705938556
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387539-to-release-24.11 origin/release-24.11
cd .worktree/backport-387539-to-release-24.11
git switch --create backport-387539-to-release-24.11
git cherry-pick -x a764bd4a0ba05042cb32568296f8072ecd94f82f
```
