From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halo: 2.20.12 -> 2.20.13
Date: Sat, 04 Jan 2025 15:36:02 +0000
Message-ID: <370594.c2571335706@nixpkgs.nixlore.dev>
In-Reply-To: <370594@nixpkgs.nixlore.dev>
References: <370594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370594#issuecomment-2571335706
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370594-to-release-24.11 origin/release-24.11
cd .worktree/backport-370594-to-release-24.11
git switch --create backport-370594-to-release-24.11
git cherry-pick -x 2c954c74fd145e310df078479f69d5901217e145
```
