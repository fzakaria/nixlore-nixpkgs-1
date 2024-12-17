From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switching not working with run0
Date: Tue, 17 Dec 2024 16:01:12 +0000
Message-ID: <331484.c2548867167@nixpkgs.nixlore.dev>
In-Reply-To: <331484@nixpkgs.nixlore.dev>
References: <331484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331484#issuecomment-2548867167
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pimeys:
> ### Describe the bug
> 
> You can't switch to a new configuration by using run0.
> ### Steps To Reproduce
> 
> Steps to reproduce the behavior:
> 
>     1. `run0 nixos-rebuild switch`
> 
>     2. Failure:
> 
> 
> ```
> ❯ run0 nixos-rebuild switch
> /run/current-system/sw/bin/nixos-rebuild: line 198: sudo: command not found
> ```

Possibly fixed by https://github.com/NixOS/nixpkgs/pull/331741?
