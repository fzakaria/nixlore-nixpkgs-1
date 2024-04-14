From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: fix path patch
Date: Sun, 14 Apr 2024 09:39:21 +0000
Message-ID: <303748.rc1564592011@nixpkgs.nixlore.dev>
In-Reply-To: <303748.patch.fae8ec30eabc@nixpkgs.nixlore.dev>
References: <303748@nixpkgs.nixlore.dev> <303748.patch.fae8ec30eabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303748#discussion_r1564592011
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/test-ps2pdf-plugin.nix b/pkgs/applications/graphics/inkscape/test-ps2pdf-plugin.nix
> @@ -0,0 +1,58 @@
> +{ inkscape, runCommand, writeTextFile }:
> +
> +let
> +  svg_file = writeTextFile {

Maybe we could move this SVG into a separate file or use an existing svg file like in

https://github.com/NixOS/nixpkgs/blob/d97cd093db0726e261a54308fd0c3f71c01bfcbe/pkgs/development/libraries/xdg-desktop-portal/default.nix#L132
