From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: fix building in 2025
Date: Thu, 02 Jan 2025 16:04:00 +0000
Message-ID: <370234.c2568006325@nixpkgs.nixlore.dev>
In-Reply-To: <370234@nixpkgs.nixlore.dev>
References: <370234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370234#issuecomment-2568006325
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370234-to-release-24.11 origin/release-24.11
cd .worktree/backport-370234-to-release-24.11
git switch --create backport-370234-to-release-24.11
git cherry-pick -x 87ba234f1bcb9fb80e87754dac9828196103aeba
```
