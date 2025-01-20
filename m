From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Mon, 20 Jan 2025 23:50:40 +0000
Message-ID: <366043.rc1922917359@nixpkgs.nixlore.dev>
In-Reply-To: <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1922917359
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "h3poteto";
> +    repo = "fedistar";
> +    tag = "v${version}";
> +    hash = "sha256-x7PljFqxC3Zht3ZEAZTA6/BClZ0g7VH2HpQLGKqQ8qo=";
> +  };
> +  frontend-build = stdenvNoCC.mkDerivation (finalAttrs: {
> +    pname = "fedistar-frontend";

This is more descriptive and matches the inner `pname`
```suggestion
  fedistar-frontend = stdenvNoCC.mkDerivation (finalAttrs: {
    pname = "fedistar-frontend";
```
