From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.10.2 -> 0.11.0
Date: Wed, 24 Apr 2024 21:26:33 +0000
Message-ID: <305305.rc1578538781@nixpkgs.nixlore.dev>
In-Reply-To: <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
References: <305305@nixpkgs.nixlore.dev> <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305305#discussion_r1578538781
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -216,9 +230,12 @@ stdenv.mkDerivation rec {
>      sed -i -e 's#execlp("mosflm"#execl("${mosflm}/bin/mosflm"#' libcrystfel/src/indexers/mosflm.c;
>    '';
>  
> +  mesonBuildType = "debugoptimized";

Why?
