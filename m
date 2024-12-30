From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: fix build
Date: Mon, 30 Dec 2024 13:06:13 +0000
Message-ID: <369354.rc1899531908@nixpkgs.nixlore.dev>
In-Reply-To: <369354.rc1899526278@nixpkgs.nixlore.dev>
References: <369354@nixpkgs.nixlore.dev> <369354.rc1899526278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369354#discussion_r1899531908
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdesktop/package.nix b/pkgs/by-name/rd/rdesktop/package.nix
> @@ -48,6 +49,13 @@ stdenv.mkDerivation (rec {
> [...]
>    ] ++ lib.optional (!enableCredssp) "--disable-credssp";
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/rdesktop/rdesktop/commit/53ba87dc174175e98332e22355ad8662c02880d6.patch";
> +      hash = "sha256-ORGHdabSu9kVkNovweqFVS53dx6NbiryPlgi6Qp83BA=";
> +    })
> +  ];

@paparodeo Done.
