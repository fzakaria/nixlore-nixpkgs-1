From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvswitch: 3.2.1 -> 3.2.2; openvswitch-lts: 2.17.8 -> 2.17.9
Date: Fri, 09 Feb 2024 04:01:14 +0000
Message-ID: <287337.c1935299893@nixpkgs.nixlore.dev>
In-Reply-To: <287337@nixpkgs.nixlore.dev>
References: <287337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287337#issuecomment-1935299893
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287337-to-release-23.11 origin/release-23.11
cd .worktree/backport-287337-to-release-23.11
git switch --create backport-287337-to-release-23.11
git cherry-pick -x c4be8e51b8d7bd3d7d7cd3abfc8e31f39f854c10 e43d00a71a99a5bfdcc829cb644579815f49abfa
```
