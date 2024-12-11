From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Wed, 11 Dec 2024 06:17:35 +0000
Message-ID: <355636.rc1879411172@nixpkgs.nixlore.dev>
In-Reply-To: <355636.rc1876302405@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev> <355636.rc1876302405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#discussion_r1879411172
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Library/Input Methods"
> +    mkdir -p "$out/Library/Containers"
> +    cp -a "Library/Input Methods/macSKK.app" "$out/Library/Input Methods"
> +    cp -a "Library/Containers/net.mtgto.inputmethod.macSKK" "$out/Library/Containers"

Done.
