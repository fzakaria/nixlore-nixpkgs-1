From: "acesyde" <acesyde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitversion: init at 5.12.0
Date: Fri, 08 Mar 2024 18:33:36 +0000
Message-ID: <289799.c1986207605@nixpkgs.nixlore.dev>
In-Reply-To: <289799@nixpkgs.nixlore.dev>
References: <289799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289799#issuecomment-1986207605
X-GitHub-Login: acesyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know you'd rather just get this merged, but I was wondering how I can test this package? I'm not very familiar with .NET, but the package built fine on my mac, and looking at the package it seems the platforms should rather be
> 
> ```
>     platforms = platforms.unix ++ platforms.windows;
> ```
> 
> I tried to just run it, but that didn't seem to work:
> 
> ```
> $ result/bin/dotnet-gitversion
> zsh: killed     result/bin/dotnet-gitversion
> ```

Hello, I don't understand why `platforms.windows` because currently Nix packages can't be installed directly into the os, just on a subsystem linux.

For the second part have try to execute it into a git repository ?
