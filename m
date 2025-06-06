From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.130.0 -> 1.131.0
Date: Fri, 06 Jun 2025 08:35:36 +0000
Message-ID: <413629.c2948508790@nixpkgs.nixlore.dev>
In-Reply-To: <413629@nixpkgs.nixlore.dev>
References: <413629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413629#issuecomment-2948508790
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-413629-to-release-24.11 origin/release-24.11
cd .worktree/backport-413629-to-release-24.11
git switch --create backport-413629-to-release-24.11
git cherry-pick -x 9b9b529bfa166922a672c7c13ffe872475d90ed1
```
