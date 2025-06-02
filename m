From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: 1.2.1 -> 1.3.0
Date: Mon, 02 Jun 2025 17:03:46 +0000
Message-ID: <362506.c2931619340@nixpkgs.nixlore.dev>
In-Reply-To: <362506@nixpkgs.nixlore.dev>
References: <362506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362506#issuecomment-2931619340
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362506-to-release-24.11 origin/release-24.11
cd .worktree/backport-362506-to-release-24.11
git switch --create backport-362506-to-release-24.11
git cherry-pick -x c6b810292b497980bab1b477e62ded50cf9b6586
```
