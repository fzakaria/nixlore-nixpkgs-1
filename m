From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.96.4.25026 -> 1.97.2.25045
Date: Sun, 09 Mar 2025 16:04:34 +0000
Message-ID: <383513.c2708933744@nixpkgs.nixlore.dev>
In-Reply-To: <383513@nixpkgs.nixlore.dev>
References: <383513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383513#issuecomment-2708933744
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383513-to-release-24.11 origin/release-24.11
cd .worktree/backport-383513-to-release-24.11
git switch --create backport-383513-to-release-24.11
git cherry-pick -x c7891b38abc1f68dca5a74d9807e9543e89d8fe4
```
