From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supernote-tool: init at 0.4.3; pythonPackages.potracer: init at 0.0.4
Date: Wed, 05 Jun 2024 23:35:04 +0000
Message-ID: <261311.rc1628561124@nixpkgs.nixlore.dev>
In-Reply-To: <261311.patch.d0ed2391be90@nixpkgs.nixlore.dev>
References: <261311@nixpkgs.nixlore.dev> <261311.patch.d0ed2391be90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261311#discussion_r1628561124
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supernote-tool/package.nix b/pkgs/by-name/su/supernote-tool/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pillow
> +    potracer
> +    pypng
> +    svglib
> +    svgwrite
> +  ];
> +
> +  meta = with lib; {

please set `meta.platforms`
