From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Sat, 14 Dec 2024 02:12:37 +0000
Message-ID: <347792.rc1884729539@nixpkgs.nixlore.dev>
In-Reply-To: <347792.patch.48f87ec946fe@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev> <347792.patch.48f87ec946fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#discussion_r1884729539
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -55,13 +55,13 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    postFixup = ''
> -    wrapProgram $out/bin/krun $wrapArgs \
> +    wrapProgram $out/bin/muvm $wrapArgs \
>        --set-default OPENGL_DRIVER ${opengl-driver}

I don't think this does anything without https://github.com/AsahiLinux/muvm/pull/38.
