From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uartboot: init at 0.1.1
Date: Thu, 08 Aug 2024 17:06:58 +0000
Message-ID: <333260.rc1709939309@nixpkgs.nixlore.dev>
In-Reply-To: <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
References: <333260@nixpkgs.nixlore.dev> <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333260#discussion_r1709939309
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uartboot/package.nix b/pkgs/by-name/mt/mtk_uartboot/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256-At+HkvHcn6kAkSxBqFlaxUTZ7Xuy2lARMFQ2i6uybSk=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.IOKit
> +  ];
> +
> +  meta = with lib; {
> +    description = "A third-party tool to load and execute binaries over UART for Mediatek SoCs";

*`meta.description` must: [...] Not start with the definite or an indefinite article.*
> https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

```suggestion
    description = "third-party tool to load and execute binaries over UART for Mediatek SoCs";
```
