From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2025.1 -> 2025.1.3
Date: Wed, 18 Jun 2025 20:59:52 +0000
Message-ID: <413926.c2985672541@nixpkgs.nixlore.dev>
In-Reply-To: <413926@nixpkgs.nixlore.dev>
References: <413926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413926#issuecomment-2985672541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-413926-to-release-25.05 origin/release-25.05
cd .worktree/backport-413926-to-release-25.05
git switch --create backport-413926-to-release-25.05
git cherry-pick -x bbfa08dc36dd46b807950b5a1b47f23a88209ff3 095aec59971c98dda9295f1d432eeecc36c05a87
```
