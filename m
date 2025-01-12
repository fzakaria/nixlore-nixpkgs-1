From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Sun, 12 Jan 2025 02:44:29 +0000
Message-ID: <355636.rc1912350844@nixpkgs.nixlore.dev>
In-Reply-To: <355636.rc1912347378@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev> <355636.rc1912347378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#discussion_r1912350844
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp -a "Library/Containers/net.mtgto.inputmethod.macSKK" "$out/Library/Containers/"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Yet Another macOS SKK Input Method";
> +    homepage = "https://github.com/mtgto/macSKK";

Done.
