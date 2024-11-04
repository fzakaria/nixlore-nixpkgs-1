From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Mon, 04 Nov 2024 01:05:42 +0000
Message-ID: <302495.rc1827111606@nixpkgs.nixlore.dev>
In-Reply-To: <302495.rc1704427872@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev> <302495.rc1704427872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1827111606
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ fontconfig freetype libxcb ];
> +
> +  meta = with lib; {
> +    description = "A CLI/Lib to take amazing screenshot of code";

@afh it's ready. Thank you, I changed the description and also made changes to the code because the package was updated.
