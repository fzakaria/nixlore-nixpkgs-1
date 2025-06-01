From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: fix incorrect config for webadmin and spam-filter
Date: Sun, 01 Jun 2025 11:18:38 +0000
Message-ID: <412054.c2927057880@nixpkgs.nixlore.dev>
In-Reply-To: <412054@nixpkgs.nixlore.dev>
References: <412054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412054#issuecomment-2927057880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412054-to-release-24.11 origin/release-24.11
cd .worktree/backport-412054-to-release-24.11
git switch --create backport-412054-to-release-24.11
git cherry-pick -x b7ab1fa981ffbc2adbc63de403c2b49368ca8c6b
```
