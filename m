From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm-provision: 1.2.1 -> 1.3.0
Date: Sun, 08 Jun 2025 15:36:42 +0000
Message-ID: <414697.c2954141094@nixpkgs.nixlore.dev>
In-Reply-To: <414697@nixpkgs.nixlore.dev>
References: <414697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414697#issuecomment-2954141094
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414697-to-release-25.05 origin/release-25.05
cd .worktree/backport-414697-to-release-25.05
git switch --create backport-414697-to-release-25.05
git cherry-pick -x b7f5fce1cacaee5fe9636d45c18c35a1d990787c 5f833b1008e4d101e985648dd0b558e2ad46b010
```
