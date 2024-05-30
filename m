From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 21:34:20 +0000
Message-ID: <315196.rc1621451864@nixpkgs.nixlore.dev>
In-Reply-To: <315196.rc1621407814@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev> <315196.rc1621407814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#discussion_r1621451864
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    kdePackages.kirigami
> +    kdePackages.ksvg
> +    kdePackages.libplasma
> +    kdePackages.full
> +    kdePackages.frameworkintegration
> +  ];
> +
> +  buildPhase = ''

I agree using `cmakeFlags` should be more than enough  (if that's even needed)
