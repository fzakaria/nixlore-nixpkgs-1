From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.3 -> 0.2.4
Date: Thu, 23 Jan 2025 17:37:01 +0000
Message-ID: <374421.c2610536127@nixpkgs.nixlore.dev>
In-Reply-To: <374421@nixpkgs.nixlore.dev>
References: <374421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374421#issuecomment-2610536127
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374421-to-release-24.11 origin/release-24.11
cd .worktree/backport-374421-to-release-24.11
git switch --create backport-374421-to-release-24.11
git cherry-pick -x 08845d5eab463c0f64e69a3aa8910b8e2f1d62e8
```
