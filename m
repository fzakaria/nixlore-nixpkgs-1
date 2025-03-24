From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pydantic-argparse-extensible: init at 1.3.6
Date: Mon, 24 Mar 2025 17:28:14 +0000
Message-ID: <391938.c2748891059@nixpkgs.nixlore.dev>
In-Reply-To: <391938@nixpkgs.nixlore.dev>
References: <391938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391938#issuecomment-2748891059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391938-to-release-24.11 origin/release-24.11
cd .worktree/backport-391938-to-release-24.11
git switch --create backport-391938-to-release-24.11
git cherry-pick -x 63e421982cd938db79f73b9882bc6500190bdad5
```
