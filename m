From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: 7.1.1-45 -> 7.1.1-46
Date: Fri, 28 Mar 2025 18:17:14 +0000
Message-ID: <391269.c2762106472@nixpkgs.nixlore.dev>
In-Reply-To: <391269@nixpkgs.nixlore.dev>
References: <391269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391269#issuecomment-2762106472
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391269-to-release-24.11 origin/release-24.11
cd .worktree/backport-391269-to-release-24.11
git switch --create backport-391269-to-release-24.11
git cherry-pick -x 124810b19fa555b684b3127b71707d2f27b8769c 007c571dc5885771c16133bbe38c106254e36f0d
```
