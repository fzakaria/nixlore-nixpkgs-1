From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.52.0 -> 0.53.0
Date: Sat, 05 Jul 2025 09:15:21 +0000
Message-ID: <422604.c3038581766@nixpkgs.nixlore.dev>
In-Reply-To: <422604@nixpkgs.nixlore.dev>
References: <422604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422604#issuecomment-3038581766
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422604-to-release-25.05 origin/release-25.05
cd .worktree/backport-422604-to-release-25.05
git switch --create backport-422604-to-release-25.05
git cherry-pick -x 96815e52176dcd454a6504e2a36b125666efb3e2
```
