From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Linux kernels 2023-12-28
Date: Fri, 29 Dec 2023 14:53:30 +0000
Message-ID: <277406.c1872146820@nixpkgs.nixlore.dev>
In-Reply-To: <277406@nixpkgs.nixlore.dev>
References: <277406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277406#issuecomment-1872146820
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277406-to-release-23.11 origin/release-23.11
cd .worktree/backport-277406-to-release-23.11
git switch --create backport-277406-to-release-23.11
git cherry-pick -x b76c2082ead2cbc13f8cc2c55b158eadeb1bc31b 45ae51d6d183ea4c1d7cecd15707d655af32328d 269e0c31e9f8eeeb91e0cd7afae8f497ad4f9197 0f52666e61f4bca1f6c134db9ef99d796837d1b2 cfdb96ec524972f313210874744d79393c757111
```
