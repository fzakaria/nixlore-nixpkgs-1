From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.18.0 -> 0.18.1
Date: Sat, 26 Jul 2025 17:53:55 +0000
Message-ID: <418902.c3122185074@nixpkgs.nixlore.dev>
In-Reply-To: <418902@nixpkgs.nixlore.dev>
References: <418902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418902#issuecomment-3122185074
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418902-to-release-25.05 origin/release-25.05
cd .worktree/backport-418902-to-release-25.05
git switch --create backport-418902-to-release-25.05
git cherry-pick -x acdb7d4da2c206ee9afebfd4b6ce84fc9f02581c
```
