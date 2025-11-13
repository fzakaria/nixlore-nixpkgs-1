From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: run `tailscale up` when in Stopped status, run tailscaled-set after tailscaled-autoconnect
Date: Thu, 13 Nov 2025 18:11:06 +0000
Message-ID: <409924.c3529080535@nixpkgs.nixlore.dev>
In-Reply-To: <409924@nixpkgs.nixlore.dev>
References: <409924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409924#issuecomment-3529080535
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409924-to-release-25.05 origin/release-25.05
cd .worktree/backport-409924-to-release-25.05
git switch --create backport-409924-to-release-25.05
git cherry-pick -x 5b46902a1e0e32ff41eedbf8cc4974010e9df9c4 ffca56ed9c97ef98d65f4d56b5b60b999097834b
```
