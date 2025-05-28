From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.133.1 -> 1.134.0
Date: Wed, 28 May 2025 12:54:11 +0000
Message-ID: <411592.c2916205577@nixpkgs.nixlore.dev>
In-Reply-To: <411592@nixpkgs.nixlore.dev>
References: <411592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411592#issuecomment-2916205577
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411592-to-release-25.05 origin/release-25.05
cd .worktree/backport-411592-to-release-25.05
git switch --create backport-411592-to-release-25.05
git cherry-pick -x 56632eb784483ae5e747a54ff5298f0f4c219d1b
```
