From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kernel updates for 2024-08-11
Date: Sun, 11 Aug 2024 16:19:08 +0000
Message-ID: <333927.c2282810398@nixpkgs.nixlore.dev>
In-Reply-To: <333927@nixpkgs.nixlore.dev>
References: <333927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333927#issuecomment-2282810398
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-333927-to-release-24.05 origin/release-24.05
cd .worktree/backport-333927-to-release-24.05
git switch --create backport-333927-to-release-24.05
git cherry-pick -x 272e75f4c559df248f90e7b28e8a88d3fce26f1d 3769b612dad763a65467b87938b8c039fd4dd96e 6746c3b9ae0240c77529a919e78539855b647f43 2e3f858690815217c00569e47e6ce42031a7b9c5 55d8c38c92359c42b17dc996eaaf9fd572b9b524
```
