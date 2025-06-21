From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 140.0b7 -> 140.0b9
Date: Sat, 21 Jun 2025 13:36:14 +0000
Message-ID: <418506.c2993588092@nixpkgs.nixlore.dev>
In-Reply-To: <418506@nixpkgs.nixlore.dev>
References: <418506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418506#issuecomment-2993588092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-418506-to-release-24.11 origin/release-24.11
cd .worktree/backport-418506-to-release-24.11
git switch --create backport-418506-to-release-24.11
git cherry-pick -x ca370837a91fd9857ee95c83e0fb7b104859cea9
```
