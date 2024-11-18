From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsdkv4: init at 1.3.2
Date: Mon, 18 Nov 2024 13:49:40 +0000
Message-ID: <307384.rc1846622770@nixpkgs.nixlore.dev>
In-Reply-To: <307384.patch.7cf547a2bbff@nixpkgs.nixlore.dev>
References: <307384@nixpkgs.nixlore.dev> <307384.patch.7cf547a2bbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307384#discussion_r1846622770
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsdkv4/package.nix b/pkgs/by-name/rs/rsdkv4/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ glew SDL2 libvorbis libXcursor libXext libXScrnSaver libXrandr libXi libXfixes ];
> +
> +  makeFlags = [ "RETRO_DISABLE_PLUS=1" ];
> +  installFlags = [ "prefix=$(out)" ];
> +
> +  meta = {
> +    description = "Decompilation of Sonic 1 & Sonic 2";
> +    homepage = "https://github.com/Rubberduckycooly/Sonic-1-2-2013-Decompilation";

```suggestion
    homepage = "https://github.com/RSDKModding/RSDKv4-Decompilation";
```
