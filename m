From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.80.3 -> 1.82.0
Date: Mon, 31 Mar 2025 16:11:26 +0000
Message-ID: <393600.c2766720046@nixpkgs.nixlore.dev>
In-Reply-To: <393600@nixpkgs.nixlore.dev>
References: <393600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393600#issuecomment-2766720046
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393600-to-release-24.11 origin/release-24.11
cd .worktree/backport-393600-to-release-24.11
git switch --create backport-393600-to-release-24.11
git cherry-pick -x e88a6d52006c5c99a42261886bd2966fcf57d6ac da8f1782c18c3bccdb88639c6245e315d51dfafe
```
