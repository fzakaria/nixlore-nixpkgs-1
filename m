From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Thu, 31 Jul 2025 10:59:06 +0000
Message-ID: <420797.c3139476319@nixpkgs.nixlore.dev>
In-Reply-To: <420797@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#issuecomment-3139476319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420797-to-release-25.05 origin/release-25.05
cd .worktree/backport-420797-to-release-25.05
git switch --create backport-420797-to-release-25.05
git cherry-pick -x e05a1a15ac32c6676e6a6e5e3e0f951d4b3d49b2 30f7a224325124241d2164e077ac83ae2c12cc9a
```
