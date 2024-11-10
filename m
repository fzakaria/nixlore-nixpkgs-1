From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uartboot: init at 0.1.1
Date: Sun, 10 Nov 2024 19:36:42 +0000
Message-ID: <333260.rc1835766945@nixpkgs.nixlore.dev>
In-Reply-To: <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
References: <333260@nixpkgs.nixlore.dev> <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333260#discussion_r1835766945
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uartboot/package.nix b/pkgs/by-name/mt/mtk_uartboot/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-At+HkvHcn6kAkSxBqFlaxUTZ7Xuy2lARMFQ2i6uybSk=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
> +
> +  meta = with lib; {
> +    description = "third-party tool to load and execute binaries over UART for Mediatek SoCs";

```suggestion
    description = "Third-party tool to load and execute binaries over UART for Mediatek SoCs";
```
