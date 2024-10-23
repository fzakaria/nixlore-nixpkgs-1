From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_libhv:_1.3.2_=E2=86=92_1.3.3?=
Date: Wed, 23 Oct 2024 10:27:15 +0000
Message-ID: <350316.c2431666898@nixpkgs.nixlore.dev>
In-Reply-To: <350316@nixpkgs.nixlore.dev>
References: <350316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350316#issuecomment-2431666898
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350316-to-release-24.05 origin/release-24.05
cd .worktree/backport-350316-to-release-24.05
git switch --create backport-350316-to-release-24.05
git cherry-pick -x 842cc081aec77bf146c0301fc3084436edf28280 ab48d62f62f6b966c7ae64211676148b633d14f8 87aa8fee46527e3b7f987ab8f0b7f86d7c30b885
```
