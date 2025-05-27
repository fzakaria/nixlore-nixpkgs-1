From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_eio: init at 0.5.1
Date: Tue, 27 May 2025 16:42:59 +0000
Message-ID: <411458.rc2109680473@nixpkgs.nixlore.dev>
In-Reply-To: <411458.rc2109665900@nixpkgs.nixlore.dev>
References: <411458@nixpkgs.nixlore.dev> <411458.rc2109665900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411458#discussion_r2109680473
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt_eio/default.nix b/pkgs/development/ocaml-modules/lwt_eio/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  eio,
> +  lwt,
> +}:
> +buildDunePackage rec {
> +  pname = "lwt_eio";
> +  version = "0.5.1";
> +
> +  minimalOCamlVersion = "5.0";

updated
