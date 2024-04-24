From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}{-bin}-unwrapped: 125.0b9 -> 126.0b5
Date: Wed, 24 Apr 2024 19:25:14 +0000
Message-ID: <306583.c2075678606@nixpkgs.nixlore.dev>
In-Reply-To: <306583@nixpkgs.nixlore.dev>
References: <306583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306583#issuecomment-2075678606
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-306583-to-release-23.11 origin/release-23.11
cd .worktree/backport-306583-to-release-23.11
git switch --create backport-306583-to-release-23.11
git cherry-pick -x 97e43dad5bb81d59de43db872512eb9120e96f0f 5c0cfdcf575b2022af74c94f4789339fd97b6f21 e18ffce665bcb5d67c6b4567cab1e3100907638c 37a348138bf7020ebffa175f123bf03cc1d9549d
```
