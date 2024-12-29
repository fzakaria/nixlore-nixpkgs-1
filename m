From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sun, 29 Dec 2024 03:53:50 +0000
Message-ID: <368726.rc1899057116@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898864021@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898864021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1899057116
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,226 @@
> [...]
>  
>    zigCheckFlags = finalAttrs.zigBuildFlags;
>  
> -  outputs = [
> -    "out"
> -    "terminfo"
> -    "shell_integration"
> -    "vim"

I would say a separate package that handles the vim integration would be better in my opinion as ghostty can be installed on headless systems, then if you need the vim support then you install the vim support separately if you need the vim support.
