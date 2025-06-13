From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lua-ml: 0.9.2 -> 0.9.4
Date: Fri, 13 Jun 2025 12:06:36 +0000
Message-ID: <414245.rc2144954794@nixpkgs.nixlore.dev>
In-Reply-To: <414245.rc2140289418@nixpkgs.nixlore.dev>
References: <414245@nixpkgs.nixlore.dev> <414245.rc2140289418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414245#discussion_r2144954794
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lua-ml/default.nix b/pkgs/development/ocaml-modules/lua-ml/default.nix
> @@ -1,49 +1,32 @@
> [...]
> +    repo = "lua-ml";
> +    tag = version;
> +    hash = "sha256-kMBTHzmlrRWNpWwG321jYcM61rE1J3YQkygSrfnZ6Wc=";
> +  };
> +
> +  buildInputs = [
> +    menhir
> +    odoc

Please do set `minimalOCamlVersion` to `"4.07"`.
