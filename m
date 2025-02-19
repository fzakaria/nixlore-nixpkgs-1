From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo: various fixes
Date: Wed, 19 Feb 2025 17:39:36 +0000
Message-ID: <380924.c2669330527@nixpkgs.nixlore.dev>
In-Reply-To: <380924@nixpkgs.nixlore.dev>
References: <380924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380924#issuecomment-2669330527
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380924-to-release-24.11 origin/release-24.11
cd .worktree/backport-380924-to-release-24.11
git switch --create backport-380924-to-release-24.11
git cherry-pick -x c7cfdadc2e2f424a814f0d9f7e338e32b9fdade8 abb123fed9aa2eeb808b0e879d7cb605c2939dea
```
