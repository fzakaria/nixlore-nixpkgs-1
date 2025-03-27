From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rke2: version updates for CVE-2025-1974
Date: Thu, 27 Mar 2025 18:43:38 +0000
Message-ID: <393736.c2759087273@nixpkgs.nixlore.dev>
In-Reply-To: <393736@nixpkgs.nixlore.dev>
References: <393736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393736#issuecomment-2759087273
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393736-to-release-24.11 origin/release-24.11
cd .worktree/backport-393736-to-release-24.11
git switch --create backport-393736-to-release-24.11
git cherry-pick -x 0c44a06af1b199b7bbde227c7a526fc85c51b6f3 119456550462d5149d20db20d23328474494d2f9 2bd79d7bebf3d50b2e0de78e23c27f467d11de87 23686c48d429e00c8e35e9bbe775d175b701e254
```
