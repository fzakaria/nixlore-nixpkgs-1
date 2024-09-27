From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protontricks: 1.11.1 -> 1.12.0
Date: Fri, 27 Sep 2024 13:42:20 +0000
Message-ID: <343068.c2379317673@nixpkgs.nixlore.dev>
In-Reply-To: <343068@nixpkgs.nixlore.dev>
References: <343068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343068#issuecomment-2379317673
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343068-to-release-24.05 origin/release-24.05
cd .worktree/backport-343068-to-release-24.05
git switch --create backport-343068-to-release-24.05
git cherry-pick -x 1c0e78c92b1d03232e00f40ecb41c5725f5543ac 5a9adeb2c9dd078f87b3b9ad3113671b7697d06d 41ea55435a70dd7d65b37c4cfdfac3bfeb136d3a b67916b2904b84513a56aa7c59240ba2a8c7d395 8482aefb4f11a002f73ee36a4badf650cd2375b2 7af4120e302dca65f1f451d1c8513d88424e4012 f70d7e0485606451733921ec9eb4f8a773bf049a
```
