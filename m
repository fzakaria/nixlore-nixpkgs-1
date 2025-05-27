From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_eio: init at 0.5.1
Date: Tue, 27 May 2025 16:33:43 +0000
Message-ID: <411458.rc2109665900@nixpkgs.nixlore.dev>
In-Reply-To: <411458.patch.0552e7b20b9f@nixpkgs.nixlore.dev>
References: <411458@nixpkgs.nixlore.dev> <411458.patch.0552e7b20b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411458#discussion_r2109665900
X-GitHub-Login: toastal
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

> `"ocaml" {>= "5.1.0"}`
>
> — https://github.com/ocaml-multicore/eio/blob/v0.13/eio.opam#L13

With v0.13 being the lower bound of Eio support, seems this needs to at least be version 5.1.
