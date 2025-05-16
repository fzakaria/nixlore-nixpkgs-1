From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: fix calendar again after icu77 switch
Date: Fri, 16 May 2025 17:46:11 +0000
Message-ID: <407537.c2887337532@nixpkgs.nixlore.dev>
In-Reply-To: <407537@nixpkgs.nixlore.dev>
References: <407537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407537#issuecomment-2887337532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407537-to-release-24.11 origin/release-24.11
cd .worktree/backport-407537-to-release-24.11
git switch --create backport-407537-to-release-24.11
git cherry-pick -x 9312c4398cf365f8f7eed71bb54dbbffb81b2db7
```
