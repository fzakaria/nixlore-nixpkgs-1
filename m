From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flake: fix `nix flake check --all-systems --no-build` again (again)
Date: Fri, 04 Apr 2025 13:29:48 +0000
Message-ID: <395558.c2778739490@nixpkgs.nixlore.dev>
In-Reply-To: <395558@nixpkgs.nixlore.dev>
References: <395558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395558#issuecomment-2778739490
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395558-to-release-24.11 origin/release-24.11
cd .worktree/backport-395558-to-release-24.11
git switch --create backport-395558-to-release-24.11
git cherry-pick -x 837ff226bbd44c29303611703a4085d48f0957c9 06b7e29907477081045d9e563c2c3fe61f61e063
```
