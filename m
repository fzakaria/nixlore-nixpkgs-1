From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 140.0b7 -> 140.0b9
Date: Fri, 20 Jun 2025 22:20:40 +0000
Message-ID: <418506.c2993038511@nixpkgs.nixlore.dev>
In-Reply-To: <418506@nixpkgs.nixlore.dev>
References: <418506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418506#issuecomment-2993038511
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418506-to-release-25.05 origin/release-25.05
cd .worktree/backport-418506-to-release-25.05
git switch --create backport-418506-to-release-25.05
git cherry-pick -x ca370837a91fd9857ee95c83e0fb7b104859cea9
```
