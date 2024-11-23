From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.{pgvecto-rs,timescaledb_toolkit}: fix build on darwin
Date: Sat, 23 Nov 2024 17:38:36 +0000
Message-ID: <358403.c2495553775@nixpkgs.nixlore.dev>
In-Reply-To: <358403@nixpkgs.nixlore.dev>
References: <358403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358403#issuecomment-2495553775
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358403-to-release-24.11 origin/release-24.11
cd .worktree/backport-358403-to-release-24.11
git switch --create backport-358403-to-release-24.11
git cherry-pick -x 62b175ed21902437539a1903d95cd299a4af1c51
```
