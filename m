From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron: 29.4.5 -> 29.4.6, 30.3.1 -> 30.4.0
Date: Thu, 22 Aug 2024 13:17:47 +0000
Message-ID: <336036.c2304653410@nixpkgs.nixlore.dev>
In-Reply-To: <336036@nixpkgs.nixlore.dev>
References: <336036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336036#issuecomment-2304653410
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336036-to-release-24.05 origin/release-24.05
cd .worktree/backport-336036-to-release-24.05
git switch --create backport-336036-to-release-24.05
git cherry-pick -x 0603cf535bbd36e47ec620f4c38a4c15a65dee87 617ca89ef2d3cf29a14777a968a7679ad959a7f8 de2eae76fcdf2bce2139194d8efb660985f6e0a5 a370fc86f6ce7d6bea331c3b720122aca1f31fef 21635ab4311156a70134835317bd948f3b62c9b6 eb6c2470c067c43e50101f70ef74e4d773f00473
```
