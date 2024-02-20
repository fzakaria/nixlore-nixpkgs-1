From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Tue, 20 Feb 2024 09:46:25 +0000
Message-ID: <284857.c1953834955@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-1953834955
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```console
> 
> ❯ idea-ultimate-remote-dev-server run $(pwd)
> 
> Using new app-level config directories
> 
> ERROR! Unable to locate libraries for self-contained idea distribution. Directory not found: '/nix/store/g0jh8wysmcgw1r8p2716jnaxfampvb85-idea-ultimate-2023.3.3/idea-ultimate/plugins/remote-dev-server/selfcontained/lib'.
> 
> ```
> 
>  Tested through `NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:panda2134/nixpkgs#jetbrains.idea-ultimate` it does not appear to work at the moment.

That's weird, I'll have a look tomorrow.
