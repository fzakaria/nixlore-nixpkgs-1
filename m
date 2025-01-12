From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: 1.11.1 -> 1.12.0
Date: Sun, 12 Jan 2025 20:06:22 +0000
Message-ID: <373203.c2585899090@nixpkgs.nixlore.dev>
In-Reply-To: <373203@nixpkgs.nixlore.dev>
References: <373203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373203#issuecomment-2585899090
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373203-to-release-24.11 origin/release-24.11
cd .worktree/backport-373203-to-release-24.11
git switch --create backport-373203-to-release-24.11
git cherry-pick -x a1f9903cc637a1e3199e827db9b1b81787ef7443
```
