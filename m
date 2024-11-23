From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: 13.17 -> 13.18, 14.14 -> 14.15, 15.9 -> 15.10, 16.5 -> 16.6, 17.1 -> 17.2
Date: Sat, 23 Nov 2024 11:40:22 +0000
Message-ID: <358213.c2495450396@nixpkgs.nixlore.dev>
In-Reply-To: <358213@nixpkgs.nixlore.dev>
References: <358213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358213#issuecomment-2495450396
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally and resolve any conflicts.
> 
> ```shell
> git fetch origin staging-24.05
> git worktree add -d .worktree/backport-358213-to-staging-24.05 origin/staging-24.05
> cd .worktree/backport-358213-to-staging-24.05
> git switch --create backport-358213-to-staging-24.05
> git cherry-pick -x 41dcc3c9746d282181c08b7531ff486b5fbe13f2 3aa011583b3e362b63f468da2f54953fa289f8c7 256921e7d3f563376e3eaf44328a65a67181e988 f4ef8018ac170ca6dad34b354bfcd5ab91037a7d 6aa3d742421e9ea74a91965e14a4eb760e789e58
> ```

@ma27 are you going to create the backport or should I?
