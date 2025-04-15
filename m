From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: export `class` inside `specialArgs`
Date: Tue, 15 Apr 2025 14:41:51 +0000
Message-ID: <395141.c2805583566@nixpkgs.nixlore.dev>
In-Reply-To: <395141@nixpkgs.nixlore.dev>
References: <395141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395141#issuecomment-2805583566
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395141-to-release-24.11 origin/release-24.11
cd .worktree/backport-395141-to-release-24.11
git switch --create backport-395141-to-release-24.11
git cherry-pick -x 6de9039315c8798f9d56f0045cb454767775138b
```
