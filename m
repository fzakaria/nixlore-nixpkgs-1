From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: remove mysql/InnoDB tuning settings, unbreak test
Date: Mon, 11 Aug 2025 10:58:38 +0000
Message-ID: <415523.c3174232102@nixpkgs.nixlore.dev>
In-Reply-To: <415523@nixpkgs.nixlore.dev>
References: <415523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415523#issuecomment-3174232102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415523-to-release-25.05 origin/release-25.05
cd .worktree/backport-415523-to-release-25.05
git switch --create backport-415523-to-release-25.05
git cherry-pick -x 68d450a5b8102f104db6e9f2ea133730398256d5
```
