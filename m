From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Sun, 02 Jun 2024 22:39:47 +0000
Message-ID: <312985.c2144044203@nixpkgs.nixlore.dev>
In-Reply-To: <312985@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#issuecomment-2144044203
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312985-to-release-23.11 origin/release-23.11
cd .worktree/backport-312985-to-release-23.11
git switch --create backport-312985-to-release-23.11
git cherry-pick -x 28d7b2a8a9ad7219abcfbc42278d51c717c99b1c 90c3ce8c5d067066e00e8a51d87817499173c74d ab47c793ec18dba6cf4f4c6acec11aae837dafbf 21cfe646bd5dbece7adc002fbb596f1b08f4bba7 cc76539700694921b58c45b82524bab39a70a306
```
