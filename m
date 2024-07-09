From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/qemu_guest: add virtio_gpu to initrd
Date: Tue, 09 Jul 2024 13:48:25 +0000
Message-ID: <325377.c2217797521@nixpkgs.nixlore.dev>
In-Reply-To: <325377@nixpkgs.nixlore.dev>
References: <325377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325377#issuecomment-2217797521
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325377-to-release-24.05 origin/release-24.05
cd .worktree/backport-325377-to-release-24.05
git switch --create backport-325377-to-release-24.05
git cherry-pick -x 66b896630df0a79149aea3fe6fae16cee3dd646f
```
