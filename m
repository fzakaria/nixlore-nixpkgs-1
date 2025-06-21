From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyrd: 1.7.1 -> 1.7.4
Date: Sat, 21 Jun 2025 19:22:32 +0000
Message-ID: <414667.rc2160126885@nixpkgs.nixlore.dev>
In-Reply-To: <414667.patch.a15a1cd29244@nixpkgs.nixlore.dev>
References: <414667@nixpkgs.nixlore.dev> <414667.patch.a15a1cd29244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414667#discussion_r2160126885
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
> @@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      ocamlPackages.curses
>      ocamlPackages.yojson
> +    ocamlPackages.camlp-streams

If you don't mind, can you keep this list sorted?
