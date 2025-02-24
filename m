From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niri: 25.01 -> 25.02 and refactor
Date: Mon, 24 Feb 2025 12:15:17 +0000
Message-ID: <384183.c2678245682@nixpkgs.nixlore.dev>
In-Reply-To: <384183@nixpkgs.nixlore.dev>
References: <384183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384183#issuecomment-2678245682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384183-to-release-24.11 origin/release-24.11
cd .worktree/backport-384183-to-release-24.11
git switch --create backport-384183-to-release-24.11
git cherry-pick -x 61ffcdafa9fe5f4e1237346ae521c038458254e5 92a55af5c56ef5d5ce31ad9c2a75e79fab4a1f88
```
