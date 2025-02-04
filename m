From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Tue, 04 Feb 2025 09:33:13 +0000
Message-ID: <361759.c2633348159@nixpkgs.nixlore.dev>
In-Reply-To: <361759@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#issuecomment-2633348159
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361759-to-release-24.11 origin/release-24.11
cd .worktree/backport-361759-to-release-24.11
git switch --create backport-361759-to-release-24.11
git cherry-pick -x 6a5dff7af0e7dc22b357eaadd13929e19823710d
```
