From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 26 Jul 2024 20:37:10 +0000
Message-ID: <311459.rc1693584953@nixpkgs.nixlore.dev>
In-Reply-To: <311459.rc1693372819@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev> <311459.rc1693372819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#discussion_r1693584953
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/nixpkgs-manual/options-doc.nix b/pkgs/data/documentation/nixpkgs-manual/options-doc.nix
> @@ -0,0 +1,32 @@
> +# NB: This file describes the Nixpkgs manual, which happens to use module docs infra originally developed for NixOS.
> +{ lib, nixosOptionsDoc }:
> +
> +let
> +  inherit (lib.strings) hasPrefix removePrefix;
> +
> +  modules = lib.evalModules {
> +    modules = [ ../../../top-level/config.nix ];

Agree. I'll do that separately, I think.
