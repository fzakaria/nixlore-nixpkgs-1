From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: 2.3.0 -> 2.4
Date: Sun, 04 Feb 2024 10:28:32 +0000
Message-ID: <278165.rc1477263099@nixpkgs.nixlore.dev>
In-Reply-To: <278165.rc1464744511@nixpkgs.nixlore.dev>
References: <278165@nixpkgs.nixlore.dev> <278165.rc1464744511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278165#discussion_r1477263099
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
> @@ -48,6 +48,7 @@ in mkDerivation rec {
>      cmake
>      doxygen
>      graphviz
> +    qt5.wrapQtAppsHook

Done.
