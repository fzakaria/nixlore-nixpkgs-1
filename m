From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: make enabled module actually be enabled
Date: Tue, 22 Apr 2025 10:58:20 +0000
Message-ID: <361373.c2820953362@nixpkgs.nixlore.dev>
In-Reply-To: <361373@nixpkgs.nixlore.dev>
References: <361373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361373#issuecomment-2820953362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361373-to-release-24.11 origin/release-24.11
cd .worktree/backport-361373-to-release-24.11
git switch --create backport-361373-to-release-24.11
git cherry-pick -x e2b65c023983cd579e1f9eb050504fd5959ecb41 a6c31c856b44058079de808793f762aca38dadca
```
