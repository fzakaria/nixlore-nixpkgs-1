From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_radicle-{explorer,httpd}:_0.18.2_=E2=86=92_0.19?= =?utf-8?q?.1?=
Date: Tue, 17 Jun 2025 09:48:01 +0000
Message-ID: <414501.c2979694684@nixpkgs.nixlore.dev>
In-Reply-To: <414501@nixpkgs.nixlore.dev>
References: <414501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414501#issuecomment-2979694684
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414501-to-release-25.05 origin/release-25.05
cd .worktree/backport-414501-to-release-25.05
git switch --create backport-414501-to-release-25.05
git cherry-pick -x d0a93ecbda813d2e80afa5b15d63dc3c74c14514
```
