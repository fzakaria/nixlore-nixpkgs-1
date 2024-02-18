From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.9.0+463 -> 2023.12.1+402
Date: Sun, 18 Feb 2024 01:06:05 +0000
Message-ID: <289393.rc1493509858@nixpkgs.nixlore.dev>
In-Reply-To: <289393.patch.434c3c83dedd@nixpkgs.nixlore.dev>
References: <289393@nixpkgs.nixlore.dev> <289393.patch.434c3c83dedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289393#discussion_r1493509858
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -62,8 +63,8 @@ let
>    rsconnectSrc = fetchFromGitHub {
>      owner = "rstudio";
>      repo = "rsconnect";
> -    rev = "5175a927a41acfd9a21d9fdecb705ea3292109f2";
> -    hash = "sha256-c1fFcN6KAfxXv8bv4WnIqQKg1wcNP2AywhEmIbyzaBA=";
> +    rev = "872b53e3d39a43c543498f437587fd7fb7fdca59";

I meant to leave a comment here instead, sorry :sweat_smile: 

https://github.com/NixOS/nixpkgs/pull/289393#pullrequestreview-1887058463
