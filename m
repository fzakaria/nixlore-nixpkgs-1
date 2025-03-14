From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.56.1 -> 1.56.2
Date: Fri, 14 Mar 2025 20:13:35 +0000
Message-ID: <389556.c2725656168@nixpkgs.nixlore.dev>
In-Reply-To: <389556@nixpkgs.nixlore.dev>
References: <389556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389556#issuecomment-2725656168
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-389556-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-389556-to-staging-24.11
git switch --create backport-389556-to-staging-24.11
git cherry-pick -x 41e631fb79b8b09eb12e9b21a62c859a013cb1a8
```
