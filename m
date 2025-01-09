From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: 1.6.2 -> 1.6.3
Date: Thu, 09 Jan 2025 05:08:57 +0000
Message-ID: <372262.rc1908174821@nixpkgs.nixlore.dev>
In-Reply-To: <372262.patch.5bfaa707168a@nixpkgs.nixlore.dev>
References: <372262@nixpkgs.nixlore.dev> <372262.patch.5bfaa707168a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372262#discussion_r1908174821
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
> @@ -32,11 +32,11 @@ in
> [...]
> -  version = "1.6.2";
> +  version = "1.6.3";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/scribus/scribus-devel/scribus-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-fv+bH0fjcuVrs2nx2+GP5JEBeJtea8/beJDgNGtkE4M=";
> +    hash = "sha256-CuWM7UEBAegmVeO0wgoHDPF2cUWtojPc73wguLpr1Ic=";
>    };

maybe it needs a `tag = "v${version}";`
