From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: expose make flags for modules in `linuxKernel.packages.linux_X_Y`
Date: Mon, 27 Jan 2025 16:37:33 +0000
Message-ID: <377327.c2616312884@nixpkgs.nixlore.dev>
In-Reply-To: <377327@nixpkgs.nixlore.dev>
References: <377327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377327#issuecomment-2616312884
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377327-to-release-24.11 origin/release-24.11
cd .worktree/backport-377327-to-release-24.11
git switch --create backport-377327-to-release-24.11
git cherry-pick -x 5645cd22d4a4ed66449986cd96f49ebc043cb5d6
```
