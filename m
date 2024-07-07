From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.xenstore: drop cstruct dependency
Date: Sun, 07 Jul 2024 08:35:58 +0000
Message-ID: <324913.rc1667639088@nixpkgs.nixlore.dev>
In-Reply-To: <324913.rc1667629887@nixpkgs.nixlore.dev>
References: <324913@nixpkgs.nixlore.dev> <324913.rc1667629887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324913#discussion_r1667639088
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xenstore/default.nix b/pkgs/development/ocaml-modules/xenstore/default.nix
> @@ -9,21 +13,25 @@ buildDunePackage rec {
>    minimalOCamlVersion = "4.08";
>    duneVersion = "3";

Removed on [b952554](https://github.com/NixOS/nixpkgs/commit/b952554a81d842392bbfdca2ddf0164b9b0794c4).
