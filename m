From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 1.0.0 -> 1.0.1
Date: Fri, 24 Jan 2025 20:05:08 +0000
Message-ID: <363542.c2613292617@nixpkgs.nixlore.dev>
In-Reply-To: <363542@nixpkgs.nixlore.dev>
References: <363542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363542#issuecomment-2613292617
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363542-to-release-24.11 origin/release-24.11
cd .worktree/backport-363542-to-release-24.11
git switch --create backport-363542-to-release-24.11
git cherry-pick -x 20eda972b6bf30a1d80cd749038344c177477011
```
