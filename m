From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Sun, 02 Jun 2024 22:14:56 +0000
Message-ID: <316496.rc1623661475@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#discussion_r1623661475
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson_201601w/default.nix b/pkgs/misc/drivers/epson_201601w/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +         Epson L382 Series
> +
> +      To use the driver adjust your configuration.nix file:
> +        services.printing = {
> +          enable = true;
> +          drivers = [ pkgs.epson_201601w ];
> +        };
> +    '';

 `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];` - forgot about that one.
Info: https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance
