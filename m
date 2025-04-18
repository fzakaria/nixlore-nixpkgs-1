From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osu-lazer{,-bin}: 2025.321.0 -> 2025.418.1
Date: Fri, 18 Apr 2025 19:12:04 +0000
Message-ID: <399811.c2816046765@nixpkgs.nixlore.dev>
In-Reply-To: <399811@nixpkgs.nixlore.dev>
References: <399811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399811#issuecomment-2816046765
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399811-to-release-24.11 origin/release-24.11
cd .worktree/backport-399811-to-release-24.11
git switch --create backport-399811-to-release-24.11
git cherry-pick -x 782654d55e7c1ce77e5ab82b52cb71b16b7a771c b055e9e5608c41be60a156b92f1828e7b2b15b32 1495777f24e32c351f7349fb386580348a1e5011 45c3f44729e375093a85107069558ba56d937c72
```
