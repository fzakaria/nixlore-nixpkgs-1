From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.9.0+463 -> 2023.12.1+402
Date: Tue, 05 Mar 2024 20:37:53 +0000
Message-ID: <289393.rc1513473861@nixpkgs.nixlore.dev>
In-Reply-To: <289393.patch.434c3c83dedd@nixpkgs.nixlore.dev>
References: <289393@nixpkgs.nixlore.dev> <289393.patch.434c3c83dedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289393#discussion_r1513473861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -43,15 +43,15 @@ let
> [...]
> +  RSTUDIO_VERSION_SUFFIX = "+402";
>  
>    src = fetchFromGitHub {
>      owner = "rstudio";
>      repo = "rstudio";
> -    rev = "v${version}";
> -    hash = "sha256-FwNuU2rbE3GEhuwphvZISUMhvSZJ6FjjaZ1oQ9F8NWc=";
> +    rev = "${version}";

```suggestion
    rev = version;
```
