From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.aria2p: enable tui by default; mark broken on darwin
Date: Fri, 27 Jun 2025 03:20:18 +0000
Message-ID: <419979.c3011289368@nixpkgs.nixlore.dev>
In-Reply-To: <419979@nixpkgs.nixlore.dev>
References: <419979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419979#issuecomment-3011289368
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally and resolve any conflicts.
> 
> ```shell
> git fetch origin release-24.11
> git worktree add -d .worktree/backport-419979-to-release-24.11 origin/release-24.11
> cd .worktree/backport-419979-to-release-24.11
> git switch --create backport-419979-to-release-24.11
> git cherry-pick -x 6f12747ade6404bcf18c2c4800ccc57f9e83efd7 44e363ac53e79f0ab78b82cb54c81e8848f5f44d bf049492518aa9d0772097d20e6e9b9d964afeaa
> ```

I’ll manually cherry pick then.
