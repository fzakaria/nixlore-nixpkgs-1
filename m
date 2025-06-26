From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: 3.0.2 -> 3.0.3
Date: Thu, 26 Jun 2025 12:27:38 +0000
Message-ID: <419991.rc2168948445@nixpkgs.nixlore.dev>
In-Reply-To: <419991.patch.7a61ac36c7ac@nixpkgs.nixlore.dev>
References: <419991@nixpkgs.nixlore.dev> <419991.patch.7a61ac36c7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419991#discussion_r2168948445
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -86,7 +77,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    substituteInPlace $out/share/applications/io.github.input_leap.InputLeap.desktop \
> +    substituteInPlace $out/share/applications/io.github.input_leap.input-leap.desktop \
>        --replace "Exec=input-leap" "Exec=$out/bin/input-leap"

Please remove this, it is not needed in most cases: https://github.com/NixOS/nixpkgs/issues/308324
