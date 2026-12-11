From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.multipart: 2.0.1 -> 2.0.2
Date: Fri, 11 Dec 2026 21:51:03 +0000
Message-ID: <600141.c7636042245@nixpkgs.nixlore.dev>
In-Reply-To: <600141@nixpkgs.nixlore.dev>
References: <600141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600141#issuecomment-7636042245
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-600141-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-600141-to-staging-26.05
git switch --create backport-600141-to-staging-26.05
git cherry-pick -x 2c3c8aa383790bfc282a08ea2ce33675b2060e37
```
