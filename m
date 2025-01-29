From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-formatter: 15.4.9 -> 15.4.10
Date: Wed, 29 Jan 2025 02:00:09 +0000
Message-ID: <377254.c2620470277@nixpkgs.nixlore.dev>
In-Reply-To: <377254@nixpkgs.nixlore.dev>
References: <377254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377254#issuecomment-2620470277
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377254-to-release-24.11 origin/release-24.11
cd .worktree/backport-377254-to-release-24.11
git switch --create backport-377254-to-release-24.11
git cherry-pick -x 2f809f78ca6fcc1626f365ccd450ba3c4abf827e
```
