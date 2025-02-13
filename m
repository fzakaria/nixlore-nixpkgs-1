From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: 8.11.1 -> 8.12.0
Date: Thu, 13 Feb 2025 22:32:10 +0000
Message-ID: <379541.c2657848016@nixpkgs.nixlore.dev>
In-Reply-To: <379541@nixpkgs.nixlore.dev>
References: <379541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379541#issuecomment-2657848016
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379541-to-release-24.11 origin/release-24.11
cd .worktree/backport-379541-to-release-24.11
git switch --create backport-379541-to-release-24.11
git cherry-pick -x b158812f3b9f787f3023c5bf207c34a347e55019 4608f17aa64c42756c12d751da6ffacf90d98c19 bb92d2bed29a6b759af02aab3fc3303cecbe93bd
```
