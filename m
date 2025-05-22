From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-bin-unwrapped: 138.0.1-2 -> 138.0.4-1
Date: Thu, 22 May 2025 21:22:49 +0000
Message-ID: <408447.c2902604320@nixpkgs.nixlore.dev>
In-Reply-To: <408447@nixpkgs.nixlore.dev>
References: <408447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408447#issuecomment-2902604320
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408447-to-release-24.11 origin/release-24.11
cd .worktree/backport-408447-to-release-24.11
git switch --create backport-408447-to-release-24.11
git cherry-pick -x 1d86f262ccee61f3e879429ac34a4ace86a77c44 a5fceb3f831c77cab064201076ab022328c56df0
```
