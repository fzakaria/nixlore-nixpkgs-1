From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Kernel updates for 2024-11-18
Date: Mon, 18 Nov 2024 12:24:05 +0000
Message-ID: <356881.c2482894600@nixpkgs.nixlore.dev>
In-Reply-To: <356881@nixpkgs.nixlore.dev>
References: <356881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356881#issuecomment-2482894600
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-356881-to-release-24.05 origin/release-24.05
cd .worktree/backport-356881-to-release-24.05
git switch --create backport-356881-to-release-24.05
git cherry-pick -x a7c029235d39456ff4305dffcb91711af27520a3 78450026fea2f4cf95dc9793ecc0c73865c8c49d 3471123c6da3e01ce561e947724e68e9f9daba2d 3f7febe1b4df8620cc2f479fcffa025c396606f5 17c934c9aa8143d75e3548a71393696331e87335 d5b803b0675af4a84b2c90cd1addc1540f7c91ab 1386871d141e254e4fbebd89fefcd4eb46ccf2d5 9dd1da7475146cdc8937038b9341e8e19bcf5278
```
