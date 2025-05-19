From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.system76-acpi: fix build
Date: Mon, 19 May 2025 07:43:11 +0000
Message-ID: <407169.c2889964110@nixpkgs.nixlore.dev>
In-Reply-To: <407169@nixpkgs.nixlore.dev>
References: <407169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407169#issuecomment-2889964110
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-407169-to-release-25.05 origin/release-25.05
cd .worktree/backport-407169-to-release-25.05
git switch --create backport-407169-to-release-25.05
git cherry-pick -x 3b24475288d182cdfe708cabba0f3277ab015caa 4adde8f35b6f5c6d647aeb3bca37b0d6a9dd5652
```
