From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: 1.7.3 -> 1.7.4
Date: Sat, 12 Dec 2026 15:13:22 +0000
Message-ID: <598451.c7654025657@nixpkgs.nixlore.dev>
In-Reply-To: <598451@nixpkgs.nixlore.dev>
References: <598451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598451#issuecomment-7654025657
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-598451-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-598451-to-staging-26.05
git switch --create backport-598451-to-staging-26.05
git cherry-pick -x 9d3c83b5814a9a22033634eadce106cfe7c36fb6
```
