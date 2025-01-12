From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.10.1 -> 25.01
Date: Sun, 12 Jan 2025 04:52:40 +0000
Message-ID: <373028.c2585586794@nixpkgs.nixlore.dev>
In-Reply-To: <373028@nixpkgs.nixlore.dev>
References: <373028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373028#issuecomment-2585586794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373028-to-release-24.11 origin/release-24.11
cd .worktree/backport-373028-to-release-24.11
git switch --create backport-373028-to-release-24.11
git cherry-pick -x 0f0b633307b97447f22e8e809a224edefb889fa9
```
