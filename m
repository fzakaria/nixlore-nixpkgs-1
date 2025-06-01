From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: 4.0beta20 -> 4.0beta21
Date: Sun, 01 Jun 2025 20:46:08 +0000
Message-ID: <409501.c2927871621@nixpkgs.nixlore.dev>
In-Reply-To: <409501@nixpkgs.nixlore.dev>
References: <409501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409501#issuecomment-2927871621
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-409501-to-release-24.11 origin/release-24.11
cd .worktree/backport-409501-to-release-24.11
git switch --create backport-409501-to-release-24.11
git cherry-pick -x 950655e5539e59178024c8ad02b6d8dcb6209a51
```
