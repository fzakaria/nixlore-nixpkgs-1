From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.12.16 -> 0.14.4
Date: Tue, 24 Dec 2024 13:16:59 +0000
Message-ID: <355366.c2561121253@nixpkgs.nixlore.dev>
In-Reply-To: <355366@nixpkgs.nixlore.dev>
References: <355366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355366#issuecomment-2561121253
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-355366-to-release-24.11 origin/release-24.11
cd .worktree/backport-355366-to-release-24.11
git switch --create backport-355366-to-release-24.11
git cherry-pick -x 645b40cef526c13be7cb80545a11a97245206db9 f7dbf97ea5f63a2eec07e762246d79efa00fe1ec
```
