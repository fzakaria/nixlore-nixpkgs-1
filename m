From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lua-ml: 0.9.2 -> 0.9.4
Date: Wed, 11 Jun 2025 14:05:51 +0000
Message-ID: <414245.rc2140289418@nixpkgs.nixlore.dev>
In-Reply-To: <414245.patch.4168f7e18586@nixpkgs.nixlore.dev>
References: <414245@nixpkgs.nixlore.dev> <414245.patch.4168f7e18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414245#discussion_r2140289418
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

```suggestion
```

Are you sure this library is needed?
