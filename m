From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Fri, 18 Apr 2025 16:50:54 +0000
Message-ID: <399610.rc2050866781@nixpkgs.nixlore.dev>
In-Reply-To: <399610.r2779009556@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.r2779009556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2050866781
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlibrary-desktop/package.nix b/pkgs/by-name/zl/zlibrary-desktop/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +      libXdmcp
> +      libXcursor
> +      libXinerama
> +      libxshmfence
> +    ]);
> +in
> +stdenv.mkDerivation {
> +  inherit pname version meta;

all of these can be inlined when my other comment is resolved
