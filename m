From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uartboot: init at 0.1.1
Date: Thu, 08 Aug 2024 20:02:05 +0000
Message-ID: <333260.rc1710204464@nixpkgs.nixlore.dev>
In-Reply-To: <333260.rc1709937316@nixpkgs.nixlore.dev>
References: <333260@nixpkgs.nixlore.dev> <333260.rc1709937316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333260#discussion_r1710204464
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uartboot/package.nix b/pkgs/by-name/mt/mtk_uartboot/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  cargoHash = "sha256-At+HkvHcn6kAkSxBqFlaxUTZ7Xuy2lARMFQ2i6uybSk=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.IOKit
> +  ];
> +
> +  meta = with lib; {

I don't think usage of `with lib;` in Meta is "overuse".
