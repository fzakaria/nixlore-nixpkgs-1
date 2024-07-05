From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-12 -> 0-unstable-2024-06-27
Date: Fri, 05 Jul 2024 22:16:16 +0000
Message-ID: <323486.c2211465519@nixpkgs.nixlore.dev>
In-Reply-To: <323486@nixpkgs.nixlore.dev>
References: <323486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323486#issuecomment-2211465519
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally and resolve any conflicts.
> 
> ```shell
> git fetch origin release-24.05
> git worktree add -d .worktree/backport-323486-to-release-24.05 origin/release-24.05
> cd .worktree/backport-323486-to-release-24.05
> git switch --create backport-323486-to-release-24.05
> git cherry-pick -x ea19ca0205651a8eb54597bd511146df95ecd90a
> ```

@kirillrdy can you try to resolve conflict and trigger backport please?
