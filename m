From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/tests/akkoma:_re=E2=80=90write_end?= =?utf-8?q?=E2=80=90to=E2=80=90end_test?=
Date: Fri, 14 Mar 2025 17:37:16 +0000
Message-ID: <388766.c2725354191@nixpkgs.nixlore.dev>
In-Reply-To: <388766@nixpkgs.nixlore.dev>
References: <388766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388766#issuecomment-2725354191
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388766-to-release-24.11 origin/release-24.11
cd .worktree/backport-388766-to-release-24.11
git switch --create backport-388766-to-release-24.11
git cherry-pick -x 73e68329f49a50e401c18f2a7cef8a0af37e5116
```
