From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clex: 4.6.patch10 -> 4.7
Date: Fri, 01 Dec 2023 03:53:32 +0000
Message-ID: <270785.rc1411571094@nixpkgs.nixlore.dev>
In-Reply-To: <270785.rc1411564980@nixpkgs.nixlore.dev>
References: <270785@nixpkgs.nixlore.dev> <270785.rc1411564980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270785#discussion_r1411571094
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/clex/default.nix b/pkgs/applications/file-managers/clex/default.nix
> @@ -2,11 +2,11 @@
> [...]
> -  version = "4.6.patch10";
> +  version = "4.7";
>  
>    src = fetchurl {
> -    sha256 = "03niihqk57px7rm2c84qira5jm5vw8lj5s58dximk0w5gsis4fhw";
> -    url = "${meta.homepage}/download/${pname}-${version}.tar.gz";
> +    url = "https://github.com/xitop/clex/releases/download/v${version}/clex-${version}.tar.gz";
> +    hash = "sha256-3Y3ayJEy9pHLTUSeXYeekTVdopwKLZ8vVcVarLIFnpM=";

It's not quite that issue since this is a release artefact rather than a github-generated source snapshot https://github.com/xitop/clex/releases/tag/v4.7
