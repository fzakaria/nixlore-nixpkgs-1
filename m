From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: fix riscv64-linux build
Date: Fri, 11 Dec 2026 14:10:42 +0000
Message-ID: <600686.c7623113498@nixpkgs.nixlore.dev>
In-Reply-To: <600686@nixpkgs.nixlore.dev>
References: <600686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600686#issuecomment-7623113498
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-600686-to-release-26.11 origin/release-26.11
cd .worktree/backport-600686-to-release-26.11
git switch --create backport-600686-to-release-26.11
git cherry-pick -x acc1df247612d3b7b3502b6052897fc90b2aec5a
```
