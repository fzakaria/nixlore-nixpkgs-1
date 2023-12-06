From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Adds support for `aarch64-linux`
Date: Wed, 06 Dec 2023 20:52:38 +0000
Message-ID: <272432.rc1417964377@nixpkgs.nixlore.dev>
In-Reply-To: <272432.rc1416967819@nixpkgs.nixlore.dev>
References: <272432@nixpkgs.nixlore.dev> <272432.rc1416967819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272432#discussion_r1417964377
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,12 +1,23 @@
> -{ callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
> -  signal-desktop = {
> +{ callPackage, stdenv }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
> +  signal-desktop-aarch64 = rec {

Is it now as you have imagined it @Mic92? If not, could you please give me an example.
