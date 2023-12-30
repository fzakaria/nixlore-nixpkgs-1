From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.5.9 -> 1.6.0
Date: Sat, 30 Dec 2023 18:23:03 +0000
Message-ID: <276396.rc1438676640@nixpkgs.nixlore.dev>
In-Reply-To: <276396.rc1438499807@nixpkgs.nixlore.dev>
References: <276396@nixpkgs.nixlore.dev> <276396.rc1438499807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276396#discussion_r1438676640
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -25,46 +27,46 @@
> [...]
> +  buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes wayland vulkan-headers wine ];
>  
> -    buildPhase = ''
> -      runHook preBuild
> -      make PREFIX=$out
> -      runHook postBuild
> -    '';
> +  buildPhase = ''

I'll add one next time Vinegar gets updated, for now, this seems ready to be merged right?
