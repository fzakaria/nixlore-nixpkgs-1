From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Thu, 14 Nov 2024 16:22:41 +0000
Message-ID: <355636.rc1842532638@nixpkgs.nixlore.dev>
In-Reply-To: <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev> <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#discussion_r1842532638
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p "$out/Library/Containers"
> +    cp -a "Library/Input Methods/macSKK.app" "$out/Library/Input Methods"
> +    cp -a "Library/Containers/net.mtgto.inputmethod.macSKK" "$out/Library/Containers"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Avoid `with lib;`
