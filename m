From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.fileutils: 0.6.4 -> 0.6.6
Date: Fri, 10 Jan 2025 22:33:18 +0000
Message-ID: <368554.rc1911574102@nixpkgs.nixlore.dev>
In-Reply-To: <368554.patch.fed037254544@nixpkgs.nixlore.dev>
References: <368554@nixpkgs.nixlore.dev> <368554.patch.fed037254544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368554#discussion_r1911574102
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fileutils/default.nix b/pkgs/development/ocaml-modules/fileutils/default.nix
> @@ -10,11 +10,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/gildor478/ocaml-fileutils/releases/download/v${version}/fileutils-${version}.tbz";
> -    hash = "sha256-enu2vGo2tuvawrTkap6bENNmxaLUQXpfHWih+7oKRF8=";
> +    hash = "sha256-eW1XkeK/ezv/IAz1BXp6GHhDnrzXTtDxCIz4Z1bVK+Y=";
>    };
>  
>    minimalOCamlVersion = "4.03";

```suggestion
  minimalOCamlVersion = "4.14";
```

https://github.com/gildor478/ocaml-fileutils/compare/v0.6.4...v0.6.6
