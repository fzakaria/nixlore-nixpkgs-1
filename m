From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.16.2-3 -> 1.16.2-4
Date: Sun, 16 Feb 2025 02:30:51 +0000
Message-ID: <382470.c2661198297@nixpkgs.nixlore.dev>
In-Reply-To: <382470@nixpkgs.nixlore.dev>
References: <382470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382470#issuecomment-2661198297
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382470-to-release-24.11 origin/release-24.11
cd .worktree/backport-382470-to-release-24.11
git switch --create backport-382470-to-release-24.11
git cherry-pick -x 7e0ee50b29b8a2c3f14e9fd712b5b920410f6e92
```
