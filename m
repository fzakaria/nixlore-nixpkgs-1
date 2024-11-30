From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siketyan-ghr: init at 0.4.4
Date: Sat, 30 Nov 2024 09:36:59 +0000
Message-ID: <356529.rc1864185878@nixpkgs.nixlore.dev>
In-Reply-To: <356529.rc1857351334@nixpkgs.nixlore.dev>
References: <356529@nixpkgs.nixlore.dev> <356529.rc1857351334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356529#discussion_r1864185878
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siketyan-ghr/package.nix b/pkgs/by-name/si/siketyan-ghr/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildInputs = [
> +    libgit2
> +    openssl
> +    zlib
> +    zstd
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  postInstall = ''

@FliegendeWurst 
Thanks. Fixed.
