From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: skip for staging-next / haskell-updates / python-updates
Date: Sun, 04 May 2025 12:02:23 +0000
Message-ID: <402332.c2849177530@nixpkgs.nixlore.dev>
In-Reply-To: <402332@nixpkgs.nixlore.dev>
References: <402332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402332#issuecomment-2849177530
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-402332-to-release-24.11 origin/release-24.11
cd .worktree/backport-402332-to-release-24.11
git switch --create backport-402332-to-release-24.11
git cherry-pick -x 19095200155c0164eeb1629d3ad5f2a53ad40e15 5ed0205f6a9f6b1939c5b9caf835c368b578fb62
```
