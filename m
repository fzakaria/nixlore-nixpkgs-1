From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-decoder: overhaul derivation, move to pkgs/by-name
Date: Mon, 14 Jul 2025 22:45:54 +0000
Message-ID: <418563.c3071255842@nixpkgs.nixlore.dev>
In-Reply-To: <418563@nixpkgs.nixlore.dev>
References: <418563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418563#issuecomment-3071255842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418563-to-release-25.05 origin/release-25.05
cd .worktree/backport-418563-to-release-25.05
git switch --create backport-418563-to-release-25.05
git cherry-pick -x 106ba85d7120eb4049b7764088e71fe38e5945d6
```
