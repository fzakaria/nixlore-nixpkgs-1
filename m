From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.61.3 -> 2.62.1
Date: Sat, 22 Mar 2025 14:07:51 +0000
Message-ID: <389843.c2745286825@nixpkgs.nixlore.dev>
In-Reply-To: <389843@nixpkgs.nixlore.dev>
References: <389843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389843#issuecomment-2745286825
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389843-to-release-24.11 origin/release-24.11
cd .worktree/backport-389843-to-release-24.11
git switch --create backport-389843-to-release-24.11
git cherry-pick -x 9bbd3e639cde2a2341d11cbf0073ce9a43577e3b
```
