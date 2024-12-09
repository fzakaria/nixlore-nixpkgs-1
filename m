From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi, yazi-unwrapped: 0.3.3 -> 0.4.0
Date: Mon, 09 Dec 2024 06:40:46 +0000
Message-ID: <363326.c2527065982@nixpkgs.nixlore.dev>
In-Reply-To: <363326@nixpkgs.nixlore.dev>
References: <363326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363326#issuecomment-2527065982
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds and functions on my machine. I do get these warnings while building:
> 
> ```
> warning: yazi-dds@0.4.0: not within a suitable 'git' worktree!
> warning: yazi-dds@0.4.0: VERGEN_GIT_COMMIT_DATE set to default
> warning: yazi-dds@0.4.0: VERGEN_GIT_SHA overidden
> ```
> 
> Probably fine, but thought I should mention it.

It's normal, we do override it.
