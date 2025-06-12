From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_OWNERS:_add_more_standard_environment=E2=80=93r?= =?utf-8?q?elated_libraries?=
Date: Thu, 12 Jun 2025 21:04:20 +0000
Message-ID: <410455.c2968150193@nixpkgs.nixlore.dev>
In-Reply-To: <410455@nixpkgs.nixlore.dev>
References: <410455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410455#issuecomment-2968150193
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410455-to-release-25.05 origin/release-25.05
cd .worktree/backport-410455-to-release-25.05
git switch --create backport-410455-to-release-25.05
git cherry-pick -x 1015c45b0e6082bd817e9c40342abdbd27b3df9c
```
