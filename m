From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: fix path patch
Date: Fri, 19 Apr 2024 09:09:32 +0000
Message-ID: <303748.rc1572073325@nixpkgs.nixlore.dev>
In-Reply-To: <303748.rc1564592011@nixpkgs.nixlore.dev>
References: <303748@nixpkgs.nixlore.dev> <303748.rc1564592011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303748#discussion_r1572073325
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/test-ps2pdf-plugin.nix b/pkgs/applications/graphics/inkscape/test-ps2pdf-plugin.nix
> @@ -0,0 +1,58 @@
> +{ inkscape, runCommand, writeTextFile }:
> +
> +let
> +  svg_file = writeTextFile {

hello @jtojnar , 
I tried to reduce the svg file to a minimum, but would keep external deps to a minimum.
So our test gets not broken by a change in another package.

If you think otherwise I will change to the external file.
