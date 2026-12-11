From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerc: 4.3.0 -> 4.3.1
Date: Fri, 11 Dec 2026 21:51:08 +0000
Message-ID: <600138.c7636044110@nixpkgs.nixlore.dev>
In-Reply-To: <600138@nixpkgs.nixlore.dev>
References: <600138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600138#issuecomment-7636044110
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-600138-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-600138-to-staging-26.05
git switch --create backport-600138-to-staging-26.05
git cherry-pick -x cb2ffb56494d0d510deb29977bb27ffe459db394
```
