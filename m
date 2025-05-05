From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Mon, 05 May 2025 22:42:38 +0000
Message-ID: <401497.c2852526757@nixpkgs.nixlore.dev>
In-Reply-To: <401497@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#issuecomment-2852526757
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401497-to-release-24.11 origin/release-24.11
cd .worktree/backport-401497-to-release-24.11
git switch --create backport-401497-to-release-24.11
git cherry-pick -x 9e608fbfac3e59a209e89dfcbd449c06c34115ae
```
