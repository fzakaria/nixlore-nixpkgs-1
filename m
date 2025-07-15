From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.12.4 -> 1.12.6
Date: Tue, 15 Jul 2025 21:11:12 +0000
Message-ID: <422168.c3075677403@nixpkgs.nixlore.dev>
In-Reply-To: <422168@nixpkgs.nixlore.dev>
References: <422168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422168#issuecomment-3075677403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422168-to-release-25.05 origin/release-25.05
cd .worktree/backport-422168-to-release-25.05
git switch --create backport-422168-to-release-25.05
git cherry-pick -x e3c4aaba22ec102921421005b934ac3460351790 9ac1f1812b524074dd479bc40396a0700ecf078b
```
