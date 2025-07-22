From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: 4.8 -> 4.8.1
Date: Tue, 22 Jul 2025 06:03:43 +0000
Message-ID: <423205.c3101197800@nixpkgs.nixlore.dev>
In-Reply-To: <423205@nixpkgs.nixlore.dev>
References: <423205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423205#issuecomment-3101197800
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-423205-to-release-25.05 origin/release-25.05
cd .worktree/backport-423205-to-release-25.05
git switch --create backport-423205-to-release-25.05
git cherry-pick -x 84e25a5a990e0674b34ff7851fa6033bd0034c85
```
