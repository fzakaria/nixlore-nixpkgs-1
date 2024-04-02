From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Electron updates
Date: Tue, 02 Apr 2024 10:44:05 +0000
Message-ID: <295672.c2031667980@nixpkgs.nixlore.dev>
In-Reply-To: <295672@nixpkgs.nixlore.dev>
References: <295672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295672#issuecomment-2031667980
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-295672-to-release-23.11 origin/release-23.11
cd .worktree/backport-295672-to-release-23.11
git switch --create backport-295672-to-release-23.11
git cherry-pick -x 06227618a1381eab4a2f10ec11dc9e5c0e7feeb6 f3fb7b5980cdc8e93d9a0ee0e9a4e58c451a9ff8 806db42d25e1a95234dd6d87c0eb71e9001913ea f5dc5df8d46a5681a84684a6512851b2264a1d76 c45702dfc951818ae096aafc34b0eea990bc9a36 1f9c426744ca908110a8ab392352c843ca07a7c3 ea0df4c23b0c18cee92c2497ef04892e7d0febad
```
