From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicati: 2.0.8.1 -> 2.1.0.2
Date: Mon, 23 Dec 2024 02:43:47 +0000
Message-ID: <367283.rc1895177921@nixpkgs.nixlore.dev>
In-Reply-To: <367283.patch.3f74154fa125@nixpkgs.nixlore.dev>
References: <367283@nixpkgs.nixlore.dev> <367283.patch.3f74154fa125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367283#discussion_r1895177921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -7,48 +7,48 @@
> [...]
> +  version = "2.1.0.2";
>    channel = "beta";
> -  build_date = "2024-05-07";
> +  build_date = "2024-11-29";
>  
>    src = fetchzip {
> -    url = "https://github.com/duplicati/duplicati/releases/download/v${version}-${version}_${channel}_${build_date}/duplicati-${version}_${channel}_${build_date}.zip";
> +    url = "https://github.com/duplicati/duplicati/releases/download/v${finalAttrs.version}-${finalAttrs.version}_${finalAttrs.channel}_${finalAttrs.build_date}/duplicati-${finalAttrs.version}_${finalAttrs.channel}_${finalAttrs.build_date}.zip";

Why not use a local with finalAttrs here to reduce repetition?
