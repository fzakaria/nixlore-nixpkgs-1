From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: follow systemd /run propagation
Date: Tue, 01 Jul 2025 17:53:54 +0000
Message-ID: <405687.c3025001846@nixpkgs.nixlore.dev>
In-Reply-To: <405687@nixpkgs.nixlore.dev>
References: <405687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405687#issuecomment-3025001846
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-405687-to-release-25.05 origin/release-25.05
cd .worktree/backport-405687-to-release-25.05
git switch --create backport-405687-to-release-25.05
git cherry-pick -x 7d36daa76ab7e3ab3262ec0c34f712b3c343efed dd15d6c24881f973bb77a5a02358b7d239e71723
```
