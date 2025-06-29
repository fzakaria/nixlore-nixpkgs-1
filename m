From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] **/README.md: one sentence per line
Date: Sun, 29 Jun 2025 19:31:01 +0000
Message-ID: <421062.c3017017300@nixpkgs.nixlore.dev>
In-Reply-To: <421062@nixpkgs.nixlore.dev>
References: <421062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421062#issuecomment-3017017300
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-421062-to-release-24.11 origin/release-24.11
cd .worktree/backport-421062-to-release-24.11
git switch --create backport-421062-to-release-24.11
git cherry-pick -x b4532efe93882ae2e3fc579929a42a5a56544146 99f2e655d9db009ee0b4ede3edced5f6c882c7f4 60e35e4ded6e91524364a74b3b4ec233ed9321f2 3d505c03610b6102af6d870ae3506a151cef1f68
```
