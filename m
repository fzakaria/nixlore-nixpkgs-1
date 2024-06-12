From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Wed, 12 Jun 2024 19:10:19 +0000
Message-ID: <318604.c2163726279@nixpkgs.nixlore.dev>
In-Reply-To: <318604@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#issuecomment-2163726279
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318604-to-release-24.05 origin/release-24.05
cd .worktree/backport-318604-to-release-24.05
git switch --create backport-318604-to-release-24.05
git cherry-pick -x b867cc215f2d01b25f478c6c711b5be9374c3dac d4d5fd718d3ef05b3f47750a6d5462a4e21c321c
```
