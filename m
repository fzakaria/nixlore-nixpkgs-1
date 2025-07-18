From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Fri, 18 Jul 2025 17:41:29 +0000
Message-ID: <425068.c3090200913@nixpkgs.nixlore.dev>
In-Reply-To: <425068@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#issuecomment-3090200913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425068-to-release-25.05 origin/release-25.05
cd .worktree/backport-425068-to-release-25.05
git switch --create backport-425068-to-release-25.05
git cherry-pick -x b3bc1e31d0fc920cc11a79ed4f4bd202961addfb d1a4769b38bad1538d8b7aab3d337809f5bb5bd3 b68cc636d3d150925699486e3122a1d8da4e4984 98169225ad745c2b3c6e37129963b0e93dcde9b8
```
