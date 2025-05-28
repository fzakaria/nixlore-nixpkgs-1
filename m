From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb-apache: 2.20.0 -> 2.20.1
Date: Wed, 28 May 2025 06:47:41 +0000
Message-ID: <411551.c2915166379@nixpkgs.nixlore.dev>
In-Reply-To: <411551@nixpkgs.nixlore.dev>
References: <411551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411551#issuecomment-2915166379
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411551-to-release-25.05 origin/release-25.05
cd .worktree/backport-411551-to-release-25.05
git switch --create backport-411551-to-release-25.05
git cherry-pick -x 2ed3d938545b303348c8818f4ead3de453737e73
```
