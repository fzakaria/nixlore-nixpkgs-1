From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.3.3 -> 9.3.4
Date: Sat, 05 Jul 2025 18:13:25 +0000
Message-ID: <418599.c3039517650@nixpkgs.nixlore.dev>
In-Reply-To: <418599@nixpkgs.nixlore.dev>
References: <418599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418599#issuecomment-3039517650
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418599-to-release-25.05 origin/release-25.05
cd .worktree/backport-418599-to-release-25.05
git switch --create backport-418599-to-release-25.05
git cherry-pick -x 47a0645979bd642dcd860d332963b32587ede0f3
```
