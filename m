From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localized: Migrate ruby admin tools to by-name
Date: Tue, 29 Apr 2025 09:02:44 +0000
Message-ID: <393779.c2838014945@nixpkgs.nixlore.dev>
In-Reply-To: <393779@nixpkgs.nixlore.dev>
References: <393779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393779#issuecomment-2838014945
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393779-to-release-24.11 origin/release-24.11
cd .worktree/backport-393779-to-release-24.11
git switch --create backport-393779-to-release-24.11
git cherry-pick -x e9d89ed0eb437200cbae2c868b04a900b8365235
```
