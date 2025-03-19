From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: simplify the cargoDeps specification and remove dead code
Date: Wed, 19 Mar 2025 02:38:35 +0000
Message-ID: <384345.c2735177913@nixpkgs.nixlore.dev>
In-Reply-To: <384345@nixpkgs.nixlore.dev>
References: <384345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384345#issuecomment-2735177913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384345-to-release-24.11 origin/release-24.11
cd .worktree/backport-384345-to-release-24.11
git switch --create backport-384345-to-release-24.11
git cherry-pick -x ef987dba19b88e589718eb99c78a5e59e4e85967 d84d1eeb22a19def830ffa180fc2d004c3c69eb1 89c72ca6a20bde0b6acaebaa323eee7f1eb0ea14
```
