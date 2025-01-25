From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.nvidiaPackages.{stable,latest,beta}: fix build
Date: Sat, 25 Jan 2025 22:09:17 +0000
Message-ID: <375838.c2614115197@nixpkgs.nixlore.dev>
In-Reply-To: <375838@nixpkgs.nixlore.dev>
References: <375838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375838#issuecomment-2614115197
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375838-to-release-24.11 origin/release-24.11
cd .worktree/backport-375838-to-release-24.11
git switch --create backport-375838-to-release-24.11
git cherry-pick -x 2221b83704e8bb72d3d318a74813acb9d6148b34 5ebc7f832c3a2213bf29d19807033c6f79f74a08
```
