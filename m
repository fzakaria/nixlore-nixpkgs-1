From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Tue, 11 Jun 2024 15:20:09 +0000
Message-ID: <319047.rc1635079757@nixpkgs.nixlore.dev>
In-Reply-To: <319047.rc1635052963@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev> <319047.rc1635052963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#discussion_r1635079757
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -100,28 +93,19 @@
> [...]
>  # nix build .#mesa .#pkgsi686Linux.mesa .#pkgsCross.aarch64-multiplatform.mesa .#pkgsMusl.mesa
>  
>  let
> -  version = "24.1.1";
> -  hash = "sha256-ADiCbG9+iNkLTOb3GRkvpYyn3t9O3KoRdM972SDvieo=";
> -
> -  # Release calendar: https://www.mesa3d.org/release-calendar.html
> -  # Release frequency: https://www.mesa3d.org/releasing.html#schedule

They're really not relevant information.
