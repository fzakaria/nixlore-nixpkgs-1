From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Tue, 23 Jan 2024 16:36:30 +0000
Message-ID: <283123.rc1463582853@nixpkgs.nixlore.dev>
In-Reply-To: <283123.rc1462934799@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.rc1462934799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1463582853
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -1,29 +1,46 @@
> [...]
> +   };
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnatprove";
> +
> +  version = "fsf-${gnat_version}";

I've updated the commits to use `gnatprove-fsf-12_2022-05-25` as version scheme.
