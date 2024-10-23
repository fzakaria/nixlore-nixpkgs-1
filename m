From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: use lore URL for netfilter fix, remove linux 6.10 (EOL)
Date: Wed, 23 Oct 2024 22:38:50 +0000
Message-ID: <350757.c2433646848@nixpkgs.nixlore.dev>
In-Reply-To: <350757@nixpkgs.nixlore.dev>
References: <350757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350757#issuecomment-2433646848
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350757-to-release-24.05 origin/release-24.05
cd .worktree/backport-350757-to-release-24.05
git switch --create backport-350757-to-release-24.05
git cherry-pick -x dd50f99e26d30c115ae970e51103f89fde5d2b44 9b08aa08ad7c6e32d22ab48f5968cebef1742892 db1e1ed86114fdd837a75a4d55ecd53faefefab4
```
