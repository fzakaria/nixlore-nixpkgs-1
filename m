From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mandown: 1.11.1 -> 1.11.2
Date: Fri, 07 Mar 2025 09:17:45 +0000
Message-ID: <387782.c2705932740@nixpkgs.nixlore.dev>
In-Reply-To: <387782@nixpkgs.nixlore.dev>
References: <387782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387782#issuecomment-2705932740
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387782-to-release-24.11 origin/release-24.11
cd .worktree/backport-387782-to-release-24.11
git switch --create backport-387782-to-release-24.11
git cherry-pick -x 232647a5cf83374feb2dfd2a0e3b9ef3c8a921ac
```
