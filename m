From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.azure-identity: fix propogatedBuildImports and darwin
Date: Mon, 04 Dec 2023 14:37:18 +0000
Message-ID: <272020.c1838768138@nixpkgs.nixlore.dev>
In-Reply-To: <272020@nixpkgs.nixlore.dev>
References: <272020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272020#issuecomment-1838768138
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272020-to-release-23.11 origin/release-23.11
cd .worktree/backport-272020-to-release-23.11
git switch --create backport-272020-to-release-23.11
git cherry-pick -x 26bb95dae986aa902d4596287a3a9b37328f7b4b
```
