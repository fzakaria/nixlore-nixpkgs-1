From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chicken: 5.3.0 -> 5.4.0
Date: Fri, 19 Jul 2024 23:42:19 +0000
Message-ID: <328009.c2240702656@nixpkgs.nixlore.dev>
In-Reply-To: <328009@nixpkgs.nixlore.dev>
References: <328009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328009#issuecomment-2240702656
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328009-to-release-24.05 origin/release-24.05
cd .worktree/backport-328009-to-release-24.05
git switch --create backport-328009-to-release-24.05
git cherry-pick -x 266d23ef5dc5127dbe66d272a4707e54ca3e0723 09b16ef79b850d4ef7664b2482ffaf3f6fcc78d0 dacbe420fbc1d32d27a63fe6fcfca6e74d4ad25d 9f61def816cc7b72ac50dae865497957e3de050b
```
