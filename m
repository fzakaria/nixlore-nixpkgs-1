From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwmblocks: unstable-2020-12-27 -> 0-unstable-2024-08-24
Date: Wed, 30 Oct 2024 18:41:37 +0000
Message-ID: <349090.rc1823201582@nixpkgs.nixlore.dev>
In-Reply-To: <349090.patch.82d7b13bdc32@nixpkgs.nixlore.dev>
References: <349090@nixpkgs.nixlore.dev> <349090.patch.82d7b13bdc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349090#discussion_r1823201582
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dwmblocks/default.nix b/pkgs/applications/misc/dwmblocks/default.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "dwmblocks";
> -  version = "unstable-2020-12-27";
> +  version = "0-unstable-2020-12-27";

There have also been new commits in the meantime. It might be good to update the package.
