From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: remove link to adult content
Date: Wed, 21 Feb 2024 23:03:40 +0000
Message-ID: <289418.rc1498419045@nixpkgs.nixlore.dev>
In-Reply-To: <289418.rc1496783920@nixpkgs.nixlore.dev>
References: <289418@nixpkgs.nixlore.dev> <289418.rc1496783920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289418#discussion_r1498419045
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
> 
>    meta = {
>      homepage = "https://github.com/RicterZ/nhentai";
> -    description = "nHentai is a CLI tool for downloading doujinshi from <http://nhentai.net>";
> +    description = "nHentai is a CLI tool for downloading doujinshi";

Thank you, this is a better description.
