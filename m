From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tar: 2.6.0 -> 3.3.0 and tar-eio: init at 3.3.0
Date: Tue, 27 May 2025 16:32:59 +0000
Message-ID: <410204.rc2109664821@nixpkgs.nixlore.dev>
In-Reply-To: <410204.rc2105369666@nixpkgs.nixlore.dev>
References: <410204@nixpkgs.nixlore.dev> <410204.rc2105369666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410204#discussion_r2109664821
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tar/eio.nix b/pkgs/development/ocaml-modules/tar/eio.nix
> @@ -0,0 +1,26 @@
> [...]
> +  git,
> +}:
> +
> +buildDunePackage {
> +  pname = "tar-eio";
> +  inherit (tar) version src doCheck;
> +
> +  minimalOCamlVersion = "5.0";

changed to 5.1
