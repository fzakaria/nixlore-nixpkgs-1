From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud28: 28.0.7 -> 28.0.8, nextcloud29: 29.0.3 -> 29.0.4
Date: Mon, 22 Jul 2024 14:00:52 +0000
Message-ID: <328171.c2243040557@nixpkgs.nixlore.dev>
In-Reply-To: <328171@nixpkgs.nixlore.dev>
References: <328171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328171#issuecomment-2243040557
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328171-to-release-24.05 origin/release-24.05
cd .worktree/backport-328171-to-release-24.05
git switch --create backport-328171-to-release-24.05
git cherry-pick -x 0fde477b80d0686d821d728fe43a4a1b68d0438d 9568d1307a96c929284d68b3b5ac5cb8322a6d17 4613cf0d275b13adde2222ce9ec16f5effbd1a58 e1fe376294f95dbf6c3ed6a113974870645f59aa 2aa826256413477ec034a02a61c2a6c771964788
```
