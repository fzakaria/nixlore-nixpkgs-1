From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.cow: 2.4.0 -> 2.5.0
Date: Tue, 10 Jun 2025 08:26:34 +0000
Message-ID: <414675.rc2137248285@nixpkgs.nixlore.dev>
In-Reply-To: <414675.rc2136913803@nixpkgs.nixlore.dev>
References: <414675@nixpkgs.nixlore.dev> <414675.rc2136913803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414675#discussion_r2137248285
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cow/default.nix b/pkgs/development/ocaml-modules/cow/default.nix
> @@ -10,15 +10,14 @@
> [...]
> -  duneVersion = "3";
> -  minimalOCamlVersion = "4.08";
> -
> -  version = "2.4.0";
> +  version = "2.5.0";
>    pname = "cow";
>  
> +  minimalOCamlVersion = "4.03";

With or without this line, this package won’t *evaluate* for OCaml < 4.08.
