From: "Patrick-Poitras" <Patrick-Poitras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.merlin: add meta.mainProgram
Date: Thu, 10 Apr 2025 15:41:28 +0000
Message-ID: <397595.rc2037711270@nixpkgs.nixlore.dev>
In-Reply-To: <397595.rc2036575906@nixpkgs.nixlore.dev>
References: <397595@nixpkgs.nixlore.dev> <397595.rc2036575906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397595#discussion_r2037711270
X-GitHub-Login: Patrick-Poitras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
> @@ -95,6 +95,7 @@ buildDunePackage {
>      description = "Editor-independent tool to ease the development of programs in OCaml";
>      homepage = "https://github.com/ocaml/merlin";
>      license = licenses.mit;
> +    mainPackage = "ocamlmerlin";

Whoops! Good catch
