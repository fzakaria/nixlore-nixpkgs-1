From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uartboot: init at 0.1.1
Date: Thu, 08 Aug 2024 17:06:06 +0000
Message-ID: <333260.rc1709937693@nixpkgs.nixlore.dev>
In-Reply-To: <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
References: <333260@nixpkgs.nixlore.dev> <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333260#discussion_r1709937693
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uartboot/package.nix b/pkgs/by-name/mt/mtk_uartboot/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    darwin.apple_sdk.frameworks.IOKit
> +  ];
> +
> +  meta = with lib; {
> +    description = "A third-party tool to load and execute binaries over UART for Mediatek SoCs";
> +    homepage = "https://github.com/981213/mtk_uartboot";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ matthewcroughan ];

```suggestion
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ matthewcroughan ];
```
