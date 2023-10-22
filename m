From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 22:14:02 +0000
Message-ID: <262594.rc1367977882@nixpkgs.nixlore.dev>
In-Reply-To: <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367977882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -60,19 +78,20 @@ stdenv.mkDerivation rec {
> [...]
>      platforms = platforms.all;
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ fab ];
> +    maintainers = with maintainers; [ fab vifino ];
>    };
> -}
> +})
> +

one line to much here
