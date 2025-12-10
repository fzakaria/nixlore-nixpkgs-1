From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: 1.40.11 -> 1.41.7
Date: Wed, 10 Dec 2025 10:42:21 +0000
Message-ID: <375164.rc2606129590@nixpkgs.nixlore.dev>
In-Reply-To: <375164.patch.05041fa0504b@nixpkgs.nixlore.dev>
References: <375164@nixpkgs.nixlore.dev> <375164.patch.05041fa0504b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375164#discussion_r2606129590
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
> @@ -3,28 +3,32 @@
> [...]
> +    owner = "mintoolkit";
> +    repo = "mint";
> +    tag = version;
> +    hash = "sha256-gPssqt3/irMeKQXxwSA2UZ0j1zLumdc1NLO9kogvjOI=";
>    };
>  
> -  vendorHash = null;
> +#  vendorHash = null;

```console
error: buildGoModule: vendorHash is missing
```

```suggestion
  vendorHash = null;
```
