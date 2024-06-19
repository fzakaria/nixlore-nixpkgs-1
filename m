From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux kernels 2024-06-18
Date: Wed, 19 Jun 2024 13:52:28 +0000
Message-ID: <320866.c2178778189@nixpkgs.nixlore.dev>
In-Reply-To: <320866@nixpkgs.nixlore.dev>
References: <320866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320866#issuecomment-2178778189
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-320866-to-release-23.11 origin/release-23.11
cd .worktree/backport-320866-to-release-23.11
git switch --create backport-320866-to-release-23.11
git cherry-pick -x cf524d2185bdbb71fa99730092455ff7423caaa8 a36965d8f041679216a0b188c7418e3e78797c74
```
