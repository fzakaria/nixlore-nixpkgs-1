From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-ge-bin: GE-Proton10-2 -> GE-Proton10-3
Date: Tue, 20 May 2025 18:22:00 +0000
Message-ID: <409086.c2895410635@nixpkgs.nixlore.dev>
In-Reply-To: <409086@nixpkgs.nixlore.dev>
References: <409086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409086#issuecomment-2895410635
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409086-to-release-25.05 origin/release-25.05
cd .worktree/backport-409086-to-release-25.05
git switch --create backport-409086-to-release-25.05
git cherry-pick -x b54dae9d78e49d94d4ab1419c83bc23a038995b1 0742d7dae9403fbda29f4544ca4ad411e6494d3a
```
