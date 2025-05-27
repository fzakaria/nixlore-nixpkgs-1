From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 27 May 2025 15:38:48 +0000
Message-ID: <406531.c2913053738@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2913053738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406531-to-release-24.11 origin/release-24.11
cd .worktree/backport-406531-to-release-24.11
git switch --create backport-406531-to-release-24.11
git cherry-pick -x 646bebe3be8004e578842745136b8196f4f1fced a018d736978adf55e1b8f7bf79e736cd6d042573 0ac3a73b6a997ea5e05067577a17c613ecddcd7d 629ae4e42c4764f1e56cd64746a3f19e28ff62a0 c5dad2886a5623fc5e41054ab9ed9ff8e5f7ac91 765529dfff5cb04cd8ebf9275c9bccc9473fcbb5 ead65813623f92f8630811b1b3616877a727b1d9 8fcff2390e3224e970291975cedcbd23f743c6da 688e14d21a38135270544bfdfcc793d25dea2802
```
