From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: 2022-08-31-a0ddab6 -> <version>-unstable-2024-05-07
Date: Thu, 27 Jun 2024 06:38:06 +0000
Message-ID: <322767.rc1656540126@nixpkgs.nixlore.dev>
In-Reply-To: <322767.patch.9fa3b0f67bd1@nixpkgs.nixlore.dev>
References: <322767@nixpkgs.nixlore.dev> <322767.patch.9fa3b0f67bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322767#discussion_r1656540126
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/cli.nix b/pkgs/development/ocaml-modules/reason-native/cli.nix
> @@ -1,7 +1,12 @@
> [...]
> +buildDunePackage {
> +  inherit src;
>  
> -{
>    pname = "cli";
> +  version = "0.0.1-alpha-unstable-2024-05-07";
> +
> +  duneVersion = "3";

I think you can remove all these `duneVersion` attributes.
