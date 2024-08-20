From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Games Launcher: 2.14.1 -> 2.15.1
Date: Tue, 20 Aug 2024 09:34:35 +0000
Message-ID: <335737.rc1723008051@nixpkgs.nixlore.dev>
In-Reply-To: <335737.rc1722998012@nixpkgs.nixlore.dev>
References: <335737@nixpkgs.nixlore.dev> <335737.rc1722998012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335737#discussion_r1723008051
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -90,13 +70,14 @@ in stdenv.mkDerivation rec {
> [...]
>      ln -s \
>        "${gogdl}/bin/gogdl" \
>        "${legendary-gl}/bin/legendary" \
>        "${nile}/bin/nile" \
> -      "${lib.optionalString stdenv.isLinux "${vulkan-helper}/bin/vulkan-helper"}" \
> -      "$out/share/${appName}/build/bin/${binPlatform}"
> +      "${comet-gog}/bin/comet" \
> +      "${vulkan-helper}/bin/vulkan-helper" \

Only these two, or for all the executables?
