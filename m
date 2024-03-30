From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud26: 26.0.12 -> 26.0.13, nextcloud27: 27.1.7 -> 27.1.8, nextcloud28: 28.0.3 -> 28.0.4
Date: Sat, 30 Mar 2024 22:54:26 +0000
Message-ID: <300126.c2028488700@nixpkgs.nixlore.dev>
In-Reply-To: <300126@nixpkgs.nixlore.dev>
References: <300126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300126#issuecomment-2028488700
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-300126-to-release-23.11 origin/release-23.11
cd .worktree/backport-300126-to-release-23.11
git switch --create backport-300126-to-release-23.11
git cherry-pick -x aa7ffdd1e5c1bf27b773e02e579b5492c082dd75 2264eda25431b453264a7cc5afa1b69163b7e341 51c9db4e57ef5b10a5ca829e214f82c19c0f1262 9119e4c9dee5efeaaf9c455d9108b21e078f3907
```
