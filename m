From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 25.01 -> 25.01.1
Date: Tue, 18 Mar 2025 22:11:41 +0000
Message-ID: <375161.c2734854208@nixpkgs.nixlore.dev>
In-Reply-To: <375161@nixpkgs.nixlore.dev>
References: <375161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375161#issuecomment-2734854208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375161-to-release-24.11 origin/release-24.11
cd .worktree/backport-375161-to-release-24.11
git switch --create backport-375161-to-release-24.11
git cherry-pick -x 6ad44484f526c9c05c919ad3eb744de9f0f5db4e
```
