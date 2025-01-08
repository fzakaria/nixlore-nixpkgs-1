From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: 2.1.1 -> 2.2.0
Date: Wed, 08 Jan 2025 22:36:17 +0000
Message-ID: <370500.c2578810260@nixpkgs.nixlore.dev>
In-Reply-To: <370500@nixpkgs.nixlore.dev>
References: <370500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370500#issuecomment-2578810260
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370500-to-release-24.11 origin/release-24.11
cd .worktree/backport-370500-to-release-24.11
git switch --create backport-370500-to-release-24.11
git cherry-pick -x bd7ce4afbb250c7b269446bd07ad96dd2bf7311b 56f8d3751781457f5f953329a6a3461dfe4fccae
```
