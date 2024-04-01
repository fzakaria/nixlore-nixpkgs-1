From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railway-travel: init at 2.4.0
Date: Mon, 01 Apr 2024 15:47:03 +0000
Message-ID: <299999.rc1546473344@nixpkgs.nixlore.dev>
In-Reply-To: <299999.patch.a233581eaadd@nixpkgs.nixlore.dev>
References: <299999@nixpkgs.nixlore.dev> <299999.patch.a233581eaadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299999#discussion_r1546473344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railway-travel/package.nix b/pkgs/by-name/ra/railway-travel/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-yalFC7Pw9rq1ylLwoxLi4joTyjQsZJ/ZC61GhTNc49w=";
> +  };
> +
> +  nativeBuildInputs = [
> +    desktop-file-utils

This ...
