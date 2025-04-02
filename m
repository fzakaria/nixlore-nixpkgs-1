From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.10.0 -> 23.11.0
Date: Wed, 02 Apr 2025 08:35:45 +0000
Message-ID: <395193.c2771816777@nixpkgs.nixlore.dev>
In-Reply-To: <395193@nixpkgs.nixlore.dev>
References: <395193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395193#issuecomment-2771816777
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395193-to-release-24.11 origin/release-24.11
cd .worktree/backport-395193-to-release-24.11
git switch --create backport-395193-to-release-24.11
git cherry-pick -x 728c87d2fca9c6b5732e5ecb039578c6169adebd
```
