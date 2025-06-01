From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: 0.5.3-unstable-2025-05-19 -> 0.6.0
Date: Sun, 01 Jun 2025 01:48:02 +0000
Message-ID: <412437.c2926264133@nixpkgs.nixlore.dev>
In-Reply-To: <412437@nixpkgs.nixlore.dev>
References: <412437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412437#issuecomment-2926264133
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-412437-to-release-25.05 origin/release-25.05
cd .worktree/backport-412437-to-release-25.05
git switch --create backport-412437-to-release-25.05
git cherry-pick -x f14fe46e22544c3ea5c0c49da046dcc0855d914e
```
