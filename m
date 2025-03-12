From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_akkoma:_3.14.1_=E2=86=92_3.15.1?=
Date: Wed, 12 Mar 2025 11:50:21 +0000
Message-ID: <381201.c2717621416@nixpkgs.nixlore.dev>
In-Reply-To: <381201@nixpkgs.nixlore.dev>
References: <381201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381201#issuecomment-2717621416
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381201-to-release-24.11 origin/release-24.11
cd .worktree/backport-381201-to-release-24.11
git switch --create backport-381201-to-release-24.11
git cherry-pick -x 10ddfffcc3094aaca5852b7949077c3ef9214a95 0517cfb3a25a96ab84489317c399826e4eacad35 7422a5f4f72c1776b679687e69793a645cf7d41f cceae71bd2e9198cc85b7a70ee43ee31bd5bb315 1f4b266f2aae7799f0b1bdd19f91def607ef329a 016d391db3d325250727eeee381db05551f55ba3 0064705ca44ed8f0c98c348c21ad493474b942f8 083b0d1b4f4c5028eb28c8b1e626e6d85561c753 7f12f8cfc592f91c34b55e8382dceeb0476cae0a 895ad18cd0be08586ad1b1752b936738d84237f6 5aba2e72bb65a11c8b96460c8b7c8f5121c839ca 7dd06fbb0419d313a2e8159ce0372e15de9dc6db
```
