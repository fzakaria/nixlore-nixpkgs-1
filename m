From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: clean-up
Date: Sat, 21 Jun 2025 04:43:50 +0000
Message-ID: <410116.c2993323322@nixpkgs.nixlore.dev>
In-Reply-To: <410116@nixpkgs.nixlore.dev>
References: <410116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410116#issuecomment-2993323322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410116-to-release-25.05 origin/release-25.05
cd .worktree/backport-410116-to-release-25.05
git switch --create backport-410116-to-release-25.05
git cherry-pick -x a0d86ee26f57d6555a3990800c82fba3e13b5b60
```
