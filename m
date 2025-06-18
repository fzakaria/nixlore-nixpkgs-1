From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.14.9-zen1 -> 6.15.2-zen1, linuxKernel.kernels.linux_lqx: 6.14.9-lqx1 -> 6.14.11-lqx1
Date: Wed, 18 Jun 2025 13:19:52 +0000
Message-ID: <415724.c2984190233@nixpkgs.nixlore.dev>
In-Reply-To: <415724@nixpkgs.nixlore.dev>
References: <415724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415724#issuecomment-2984190233
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415724-to-release-25.05 origin/release-25.05
cd .worktree/backport-415724-to-release-25.05
git switch --create backport-415724-to-release-25.05
git cherry-pick -x 5acf5f82d19a61409e324f7b35cc1b9326c95fcf 633910b9b59190a6065e9dd92ecf833580aa791c
```
