From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_parabolic:_2025.1.4_=E2=86=92_2025.5.4;_libnick?= =?utf-8?q?:_2025.3.3_=E2=86=92_2025.5.3?=
Date: Sat, 31 May 2025 06:57:30 +0000
Message-ID: <407480.c2924536990@nixpkgs.nixlore.dev>
In-Reply-To: <407480@nixpkgs.nixlore.dev>
References: <407480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407480#issuecomment-2924536990
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407480-to-release-24.11 origin/release-24.11
cd .worktree/backport-407480-to-release-24.11
git switch --create backport-407480-to-release-24.11
git cherry-pick -x b3db0216cb94d2cdc0ff9043e05552fcf237e9f0 0f33726913e639ff9d0a0c3ac88aef24b1ad6655 a4142360117a0b3466c45ee6c6c740ad871aae55 a10bb7134bd5684d019f02c146a5065c4cee151f
```
