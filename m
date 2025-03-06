From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 1.0.1 -> 1.1.0
Date: Thu, 06 Mar 2025 13:04:21 +0000
Message-ID: <387398.c2703795914@nixpkgs.nixlore.dev>
In-Reply-To: <387398@nixpkgs.nixlore.dev>
References: <387398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387398#issuecomment-2703795914
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387398-to-release-24.11 origin/release-24.11
cd .worktree/backport-387398-to-release-24.11
git switch --create backport-387398-to-release-24.11
git cherry-pick -x cbf8fb2f3fe869582739b96e41739f3deb13fb3e
```
