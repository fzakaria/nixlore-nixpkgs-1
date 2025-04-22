From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pferd: 3.6.0 -> 3.7.0
Date: Tue, 22 Apr 2025 10:31:57 +0000
Message-ID: <356724.c2820892636@nixpkgs.nixlore.dev>
In-Reply-To: <356724@nixpkgs.nixlore.dev>
References: <356724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356724#issuecomment-2820892636
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356724-to-release-24.11 origin/release-24.11
cd .worktree/backport-356724-to-release-24.11
git switch --create backport-356724-to-release-24.11
git cherry-pick -x 06dda4babe70db4403b40128e893290d8dcb82f5
```
