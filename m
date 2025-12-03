From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/mediawiki:_allow_adding_programs_for_exte?= =?utf-8?q?nded_functionality_via=E2=80=A6?=
Date: Wed, 03 Dec 2025 01:57:13 +0000
Message-ID: <362643.c3604700724@nixpkgs.nixlore.dev>
In-Reply-To: <362643@nixpkgs.nixlore.dev>
References: <362643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362643#issuecomment-3604700724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-362643-to-release-25.11 origin/release-25.11
cd .worktree/backport-362643-to-release-25.11
git switch --create backport-362643-to-release-25.11
git cherry-pick -x 39cad70cfd979b96c5503c717730c16b3604cb35 13ccca1c201ce5664577aeee4774a4003fd1aac9
```
