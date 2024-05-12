From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: use full path in EDITOR environment variable
Date: Sun, 12 May 2024 04:45:01 +0000
Message-ID: <310982.c2106117031@nixpkgs.nixlore.dev>
In-Reply-To: <310982@nixpkgs.nixlore.dev>
References: <310982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310982#issuecomment-2106117031
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/run/current-system/sw/bin/nvim` could be used instead, still a full path, and would avoid the issue that you pointed out.
> 
> However I am not sure if `current-system` is always available in `/run/current-system`, or the path can be changed.
> 
> 
> 
> > setting environmental variables to store paths is almost never a good idea because you have to re-login in order to change them
> 
> 
> 
> 

There's already a bunch of packages that rely on `/run/current-system`; just searching for that in Nixpkgs should give you a lot of results
