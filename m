From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsd-finger: Add debian patches for IPv6
Date: Tue, 09 Apr 2024 12:38:02 +0000
Message-ID: <295979.rc1557563251@nixpkgs.nixlore.dev>
In-Reply-To: <295979.rc1555024746@nixpkgs.nixlore.dev>
References: <295979@nixpkgs.nixlore.dev> <295979.rc1555024746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295979#discussion_r1557563251
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bsd-finger/default.nix b/pkgs/tools/networking/bsd-finger/default.nix
> @@ -1,29 +1,33 @@
> [...]
>  
>    # outputs = [ "out" "man" ];
>  
>    env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
>  
>    patches = [
> -    ./ubuntu-0.17-9.patch
> +    ./01-legacy.patch

Thank you, I notice some patches doesn't have an upstream URL. Are they custom patches ?
