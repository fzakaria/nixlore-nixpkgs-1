From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonarr: upgrade to dotnet 8 and 4.0.11.2680 -> 4.0.12.2823
Date: Sat, 08 Feb 2025 18:06:43 +0000
Message-ID: <380045.c2645885250@nixpkgs.nixlore.dev>
In-Reply-To: <380045@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045#issuecomment-2645885250
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380045-to-release-24.11 origin/release-24.11
cd .worktree/backport-380045-to-release-24.11
git switch --create backport-380045-to-release-24.11
git cherry-pick -x 8a73d99096c927dd9baae07f27c02b55c33e48fd 16e717892acca7f7782e46021e7c9af2c8d83464 5e864681f40ef505d1e238ba390dc39bfea6a49a 31382adf95f88502f0ceddd88dab56a98dbd887c e93c5752112cfba450faa683c8c73942fbccc008 e16a609fa71d4c8a5263e9d34f952b48b347fa69
```
