From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Hardened kernel updates for 2023-12-20
Date: Fri, 29 Dec 2023 15:10:01 +0000
Message-ID: <275766.c1872157379@nixpkgs.nixlore.dev>
In-Reply-To: <275766@nixpkgs.nixlore.dev>
References: <275766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275766#issuecomment-1872157379
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-275766-to-release-23.05 origin/release-23.05
cd .worktree/backport-275766-to-release-23.05
git switch --create backport-275766-to-release-23.05
git cherry-pick -x f7c991b66d567d60540e22ead6bc718abb6f6f27 0f17835a7f48a38817c5796d3e7fc940e476fae5 e26294bf26001b4525c82afa95692395047cf2c4 226d75420f257a0b81f2b00182f7d7b3a082e387 8cfe06c9d6f49ce4aeed450515108783c8a9d1fb 5de6afea8179afa8de16c33b7e6b7bbe2569d047 f3568456727d90cd0f612899f027175105c53327
```
