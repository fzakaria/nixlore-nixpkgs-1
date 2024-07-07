From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.xenstore: drop cstruct dependency
Date: Sun, 07 Jul 2024 07:42:21 +0000
Message-ID: <324913.rc1667629887@nixpkgs.nixlore.dev>
In-Reply-To: <324913.patch.b952554a81d8@nixpkgs.nixlore.dev>
References: <324913@nixpkgs.nixlore.dev> <324913.patch.b952554a81d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324913#discussion_r1667629887
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xenstore/default.nix b/pkgs/development/ocaml-modules/xenstore/default.nix
> @@ -9,21 +13,25 @@ buildDunePackage rec {
>    minimalOCamlVersion = "4.08";
>    duneVersion = "3";

Can you remove this as well? This is the default behavior.
