From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Mon, 21 Apr 2025 13:17:44 +0000
Message-ID: <354190.rc2052375354@nixpkgs.nixlore.dev>
In-Reply-To: <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r2052375354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -48,11 +94,13 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = with lib; {
>      homepage = "https://libxmlplusplus.sourceforge.net/";
>      description = "C++ wrapper for the libxml2 XML parser library, version 3";
>      license = licenses.lgpl2Plus;
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ loskutov ];
> +    maintainers = with maintainers; [ loskutov willow ];

Please change that line according to the formatter check
