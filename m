From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: use qt5
Date: Wed, 05 Jun 2024 19:48:15 +0000
Message-ID: <317321.c2150834583@nixpkgs.nixlore.dev>
In-Reply-To: <317321@nixpkgs.nixlore.dev>
References: <317321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317321#issuecomment-2150834583
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do this instead:
> 
> ```diff
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -22217,7 +22217,7 @@ with pkgs;
> 
>    libfabric = callPackage ../development/libraries/libfabric { };
> 
> -  libfive = qt6Packages.callPackage ../development/libraries/libfive {
> +  libfive = libsForQt5.callPackage ../development/libraries/libfive {
>      python = python3;
>    };
> ```

Oh yeah, forgot to look at this file. I’ll put a fix out.
