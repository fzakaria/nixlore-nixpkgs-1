From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] positron-bin: 2025.07.0-112 -> 2025.07.0-204
Date: Fri, 04 Jul 2025 06:41:10 +0000
Message-ID: <421845.c3034712633@nixpkgs.nixlore.dev>
In-Reply-To: <421845@nixpkgs.nixlore.dev>
References: <421845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421845#issuecomment-3034712633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421845-to-release-25.05 origin/release-25.05
cd .worktree/backport-421845-to-release-25.05
git switch --create backport-421845-to-release-25.05
git cherry-pick -x 2d092f4156a78c8767d083ef91ee355a3a71d72f 6c48b9cbe5bfc05501397caa0a36f934f82c77e1
```
