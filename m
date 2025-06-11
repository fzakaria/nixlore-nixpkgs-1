From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsoft-edge: remove dependency to stdenv
Date: Wed, 11 Jun 2025 18:57:42 +0000
Message-ID: <415521.c2963856210@nixpkgs.nixlore.dev>
In-Reply-To: <415521@nixpkgs.nixlore.dev>
References: <415521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415521#issuecomment-2963856210
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415521-to-release-24.11 origin/release-24.11
cd .worktree/backport-415521-to-release-24.11
git switch --create backport-415521-to-release-24.11
git cherry-pick -x f9bf016cc83c960e616b674bcb85c0e945a2fbd7 e85e8cc51cf77013aed2924ccc78823e37b83f5d
```
