From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auditwheel: move to python3Packages, 5.1.2 -> 5.4.0
Date: Fri, 01 Dec 2023 05:25:40 +0000
Message-ID: <271225.c1835484292@nixpkgs.nixlore.dev>
In-Reply-To: <271225@nixpkgs.nixlore.dev>
References: <271225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271225#issuecomment-1835484292
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271225-to-release-23.11 origin/release-23.11
cd .worktree/backport-271225-to-release-23.11
git switch --create backport-271225-to-release-23.11
git cherry-pick -x 5e93ac23677bc29ab45a332bf146a7c25607b523 4bba00b7b9c0ab30310203734c9836a16b8f0eef d183d6c20b18035c555d6508ec93c8386b8e1875 1843618d4861d1e6b36f544fa63a7acd28af3dc6 35f4c6b9b17dd649db038171729b715b0064283a
```
