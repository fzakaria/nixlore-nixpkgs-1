From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.32.6 -> 1.32.7
Date: Fri, 20 Dec 2024 19:53:13 +0000
Message-ID: <366779.c2557633630@nixpkgs.nixlore.dev>
In-Reply-To: <366779@nixpkgs.nixlore.dev>
References: <366779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366779#issuecomment-2557633630
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-366779-to-release-24.05 origin/release-24.05
cd .worktree/backport-366779-to-release-24.05
git switch --create backport-366779-to-release-24.05
git cherry-pick -x 253a78627102ae2a284e7ca6911cf86f080d4ea7
```
