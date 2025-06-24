From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix: 2.28.3 -> 2.28.4, 2.29.0 -> 2.29.1, 2.24.14 -> 2.24.15
Date: Tue, 24 Jun 2025 23:13:34 +0000
Message-ID: <419603.c3002125575@nixpkgs.nixlore.dev>
In-Reply-To: <419603@nixpkgs.nixlore.dev>
References: <419603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419603#issuecomment-3002125575
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419603-to-release-24.11 origin/release-24.11
cd .worktree/backport-419603-to-release-24.11
git switch --create backport-419603-to-release-24.11
git cherry-pick -x 28e4681066886f043d3ba5826208a41c1ccc0961 b1e560bfc7bc25108014de7b4bc9627d7bd5df89 3b3cecb403f975b5ae346b1a87a24cf973bc28eb
```
