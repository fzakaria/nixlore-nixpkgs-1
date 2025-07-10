From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: 2025.122.141614 -> 2025.628.4510
Date: Thu, 10 Jul 2025 03:21:19 +0000
Message-ID: <422241.c3055201853@nixpkgs.nixlore.dev>
In-Reply-To: <422241@nixpkgs.nixlore.dev>
References: <422241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422241#issuecomment-3055201853
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422241-to-release-25.05 origin/release-25.05
cd .worktree/backport-422241-to-release-25.05
git switch --create backport-422241-to-release-25.05
git cherry-pick -x a98748b83dd6ebe0ae47deb08ebe36222899df4d
```
