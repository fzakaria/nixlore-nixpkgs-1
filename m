From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron{-source,-bin,-chromedriver}: updates
Date: Fri, 30 May 2025 11:19:52 +0000
Message-ID: <410869.c2922095449@nixpkgs.nixlore.dev>
In-Reply-To: <410869@nixpkgs.nixlore.dev>
References: <410869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410869#issuecomment-2922095449
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-410869-to-release-24.11 origin/release-24.11
cd .worktree/backport-410869-to-release-24.11
git switch --create backport-410869-to-release-24.11
git cherry-pick -x 0069117d96137b8cf5ad05e631446f347b99b7f5 921a5ffa402484907ac7e65edce9e48b49ae79e4 3d418677462fcbeb2b62f5b9568da94e629cb4c9 c3e63f9618aee1836ea94459635049b87fa72446 fa085c5a220304659195a6c02836a6704570f3a1 c58fd7b80b66040917309ca4b7218f43311ade82 f7dccadbd9e7217296d6e7adc828a9dac7e27d08 703edb37771013fa0aeeb5d7191adaa26651f51c f3e205a9b7e292c110a1998a2a7a78ad90c8fdb2
```
