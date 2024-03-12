From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20240220 -> 20240312
Date: Tue, 12 Mar 2024 11:49:23 +0000
Message-ID: <295288.c1991471556@nixpkgs.nixlore.dev>
In-Reply-To: <295288@nixpkgs.nixlore.dev>
References: <295288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295288#issuecomment-1991471556
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-295288-to-release-23.11 origin/release-23.11
cd .worktree/backport-295288-to-release-23.11
git switch --create backport-295288-to-release-23.11
git cherry-pick -x 3cdaeaa3980dc7d22646009ef6a4475d156c86b3
```
