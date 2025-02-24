From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6ct: 0.9 -> 0.10
Date: Mon, 24 Feb 2025 09:59:04 +0000
Message-ID: <384376.rc1967322437@nixpkgs.nixlore.dev>
In-Reply-To: <384376.patch.4c99525716bc@nixpkgs.nixlore.dev>
References: <384376@nixpkgs.nixlore.dev> <384376.patch.4c99525716bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384376#discussion_r1967322437
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qt6ct/default.nix b/pkgs/tools/misc/qt6ct/default.nix
> @@ -36,17 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "PLUGINDIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
>      "LIBDIR=${placeholder "out"}/lib"
>    ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Qt6 Configuration Tool";
>      homepage = "https://github.com/trialuser02/qt6ct";

Could you update this to the new GitHub repo?
