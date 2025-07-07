From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.bytesrw: init at 0.1.0; ocamlPackages.jsont: init at 0.1.1
Date: Mon, 07 Jul 2025 14:39:05 +0000
Message-ID: <422974.rc2190297081@nixpkgs.nixlore.dev>
In-Reply-To: <422974.rc2189250726@nixpkgs.nixlore.dev>
References: <422974@nixpkgs.nixlore.dev> <422974.rc2189250726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422974#discussion_r2190297081
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hash = "sha256-bLbTfRVz/Jzuy2LnQeTEHQGojfA34M+Xj7LODpBAVK4=";
> +  };
> +
> +  buildInputs = [
> +    # docs say these are option, but buildTopkgPackage doesn’t handle missing
> +    # dependencies
> +    brr
> +    bytesrw

See https://github.com/NixOS/nixpkgs/pull/417260#issuecomment-2992237961
