From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvisual: drop
Date: Sun, 09 Mar 2025 15:35:15 +0000
Message-ID: <388447.rc1986351934@nixpkgs.nixlore.dev>
In-Reply-To: <388447.patch.bc157d1d01af@nixpkgs.nixlore.dev>
References: <388447@nixpkgs.nixlore.dev> <388447.patch.bc157d1d01af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388447#discussion_r1986351934
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -124,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dgl_winsys=${lib.concatStringsSep "," (lib.optional enableX11 "x11" ++ lib.optional enableWayland "wayland" ++ lib.optional enableCocoa "cocoa")}"
>      (lib.mesonEnable "introspection" withIntrospection)
>      (lib.mesonEnable "doc" enableDocumentation)
> +    (lib.mesonEnable "libvisual" false)

Should be fine to remove this line now.
