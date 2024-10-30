From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_16: 16.2.0 -> 16.4.6, teleport_15: 15.4.11 -> 15.4.21
Date: Wed, 30 Oct 2024 21:42:35 +0000
Message-ID: <351209.c2448472232@nixpkgs.nixlore.dev>
In-Reply-To: <351209@nixpkgs.nixlore.dev>
References: <351209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351209#issuecomment-2448472232
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351209-to-release-24.05 origin/release-24.05
cd .worktree/backport-351209-to-release-24.05
git switch --create backport-351209-to-release-24.05
git cherry-pick -x 8c29c73a6dcf1b89ea8c0c6a8d591217d977f375 98c9f5fd29c91d00ed9f3f30a61e709298e2fbd8
```
