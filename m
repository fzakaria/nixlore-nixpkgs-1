From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fuzz: 0.11.4 -> 0.12.0
Date: Wed, 21 Feb 2024 05:50:52 +0000
Message-ID: <290295.c1955942365@nixpkgs.nixlore.dev>
In-Reply-To: <290295@nixpkgs.nixlore.dev>
References: <290295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290295#issuecomment-1955942365
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290295-to-release-23.11 origin/release-23.11
cd .worktree/backport-290295-to-release-23.11
git switch --create backport-290295-to-release-23.11
git cherry-pick -x cf1b76e6811d91275dd16b456a61760b92bb8b3e
```
