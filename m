From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janestreet: 0.16 -> 0.17
Date: Wed, 24 Jul 2024 16:25:25 +0000
Message-ID: <329201.rc1690110486@nixpkgs.nixlore.dev>
In-Reply-To: <329201.patch.f9e64424fcde@nixpkgs.nixlore.dev>
References: <329201@nixpkgs.nixlore.dev> <329201.patch.f9e64424fcde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201#discussion_r1690110486
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
> @@ -16,19 +16,17 @@
>  
>  buildDunePackage rec {
>    pname = "bistro";
> -  version = "unstable-2022-05-07";
> +  version = "unstable-2024-05-17";
>  
>    duneVersion = "3";

This can be removed. Also, a few lines below, please raise the `minimalOCamlVersion` to `4.14`.
