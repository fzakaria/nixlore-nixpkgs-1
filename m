From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-agent: add system path for exec
Date: Thu, 28 Dec 2023 21:06:59 +0000
Message-ID: <277235.c1871489584@nixpkgs.nixlore.dev>
In-Reply-To: <277235@nixpkgs.nixlore.dev>
References: <277235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277235#issuecomment-1871489584
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277235-to-release-23.11 origin/release-23.11
cd .worktree/backport-277235-to-release-23.11
git switch --create backport-277235-to-release-23.11
git cherry-pick -x 3f8b1d2d26364f9f627055387804900f3f1e0624
```
