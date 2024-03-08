From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: disable NFSD_V2_ACL on 6.1
Date: Fri, 08 Mar 2024 08:07:46 +0000
Message-ID: <294233.c1985231168@nixpkgs.nixlore.dev>
In-Reply-To: <294233@nixpkgs.nixlore.dev>
References: <294233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294233#issuecomment-1985231168
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-294233-to-release-23.11 origin/release-23.11
cd .worktree/backport-294233-to-release-23.11
git switch --create backport-294233-to-release-23.11
git cherry-pick -x e74a4b1527eecdd518dc2dfe4d13cfb203f0de4d
```
