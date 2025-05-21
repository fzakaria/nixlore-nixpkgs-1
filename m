From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Wed, 21 May 2025 13:16:42 +0000
Message-ID: <393795.c2897936758@nixpkgs.nixlore.dev>
In-Reply-To: <393795@nixpkgs.nixlore.dev>
References: <393795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393795#issuecomment-2897936758
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393795-to-release-24.11 origin/release-24.11
cd .worktree/backport-393795-to-release-24.11
git switch --create backport-393795-to-release-24.11
git cherry-pick -x 8a119c8042c38c2f6ea0e47bc0f0ddcc1b1a44bd 78678dc803275b190bf3e41ee6cccfe70e1a6814
```
