From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberchef: Add binary and desktop item
Date: Tue, 24 Jun 2025 02:56:13 +0000
Message-ID: <416329.c2998617704@nixpkgs.nixlore.dev>
In-Reply-To: <416329@nixpkgs.nixlore.dev>
References: <416329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416329#issuecomment-2998617704
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416329-to-release-25.05 origin/release-25.05
cd .worktree/backport-416329-to-release-25.05
git switch --create backport-416329-to-release-25.05
git cherry-pick -x 0c3e0f861782e61ab4cd959718918ed32475e2bf
```
