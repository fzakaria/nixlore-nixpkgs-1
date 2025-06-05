From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriametrics: 1.117.1 -> 1.118.0
Date: Thu, 05 Jun 2025 17:32:01 +0000
Message-ID: <412401.c2945401710@nixpkgs.nixlore.dev>
In-Reply-To: <412401@nixpkgs.nixlore.dev>
References: <412401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412401#issuecomment-2945401710
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412401-to-release-24.11 origin/release-24.11
cd .worktree/backport-412401-to-release-24.11
git switch --create backport-412401-to-release-24.11
git cherry-pick -x 037c360635a2a548694a4411dafa95857cfff3f7 02071f39e370bd5ade093278a7dbb0126f32d138
```
