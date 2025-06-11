From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dum: 1.0.1 -> 1.0.3
Date: Wed, 11 Jun 2025 14:07:40 +0000
Message-ID: <414913.rc2140294804@nixpkgs.nixlore.dev>
In-Reply-To: <414913.patch.6b95f042e79d@nixpkgs.nixlore.dev>
References: <414913@nixpkgs.nixlore.dev> <414913.patch.6b95f042e79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414913#discussion_r2140294804
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dum/default.nix b/pkgs/development/ocaml-modules/dum/default.nix
> @@ -24,20 +20,19 @@ stdenv.mkDerivation rec {
>      --replace "Obj.final_tag" "Obj.custom_tag"

Please fix this (`--replace` is deprecated).
