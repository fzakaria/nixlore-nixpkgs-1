From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: add .desktop entry
Date: Thu, 05 Jun 2025 13:10:36 +0000
Message-ID: <413913.rc2128821757@nixpkgs.nixlore.dev>
In-Reply-To: <413913.rc2128103775@nixpkgs.nixlore.dev>
References: <413913@nixpkgs.nixlore.dev> <413913.rc2128103775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413913#discussion_r2128821757
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
> @@ -46,10 +49,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    })
> +  ];
> +
>    installPhase = ''
>      runHook preInstall
>  
>      install -d $out/bin $out/lib
> +    mkdir -p $out/share/icons/hicolor/scalable/apps

ope, i saw the install but read it as copying bin into lib.. for some reason :D 

fixed!
