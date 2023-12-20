From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan*: 1.3.268.0 -> 1.3.274
Date: Wed, 20 Dec 2023 16:25:18 +0000
Message-ID: <275668.rc1432929779@nixpkgs.nixlore.dev>
In-Reply-To: <275668.patch.7175f8ed232e@nixpkgs.nixlore.dev>
References: <275668@nixpkgs.nixlore.dev> <275668.patch.7175f8ed232e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275668#discussion_r1432929779
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7885,10 +7885,10 @@ with pkgs;
>  
>    volctl = callPackage ../tools/audio/volctl { };
>  
> -  volk = if (stdenv.isDarwin && stdenv.isAarch64) then
> -    (callPackage ../development/libraries/volk/2.5.0.nix { })
> +  libvolk = if (stdenv.isDarwin && stdenv.isAarch64) then

I had to resolve a naming conflict. Renaming this to libvolk seems appropriate: https://www.libvolk.org/
