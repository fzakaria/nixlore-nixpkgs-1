From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dum: 1.0.1 -> 1.0.3
Date: Fri, 13 Jun 2025 11:39:51 +0000
Message-ID: <414913.rc2144915862@nixpkgs.nixlore.dev>
In-Reply-To: <414913.rc2140294804@nixpkgs.nixlore.dev>
References: <414913@nixpkgs.nixlore.dev> <414913.rc2140294804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414913#discussion_r2144915862
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dum/default.nix b/pkgs/development/ocaml-modules/dum/default.nix
> @@ -24,20 +20,19 @@ stdenv.mkDerivation rec {
>      --replace "Obj.final_tag" "Obj.custom_tag"

Thanks your pointing it out. I've changed `--replace` to `--replace-fail`.
