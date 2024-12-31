From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 5.2.0 -> 5.2.1
Date: Tue, 31 Dec 2024 16:06:44 +0000
Message-ID: <366895.c2566561407@nixpkgs.nixlore.dev>
In-Reply-To: <366895@nixpkgs.nixlore.dev>
References: <366895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366895#issuecomment-2566561407
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366895-to-release-24.11 origin/release-24.11
cd .worktree/backport-366895-to-release-24.11
git switch --create backport-366895-to-release-24.11
git cherry-pick -x 976ec244339e39e63b3297ae7941f55de281a948
```
