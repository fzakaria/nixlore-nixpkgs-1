From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: remove link to adult content
Date: Wed, 21 Feb 2024 02:31:00 +0000
Message-ID: <289418.rc1496792072@nixpkgs.nixlore.dev>
In-Reply-To: <289418.rc1496783920@nixpkgs.nixlore.dev>
References: <289418@nixpkgs.nixlore.dev> <289418.rc1496783920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289418#discussion_r1496792072
X-GitHub-Login: eclairevoyant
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

Also I should point out - the CI check is failing on `pkgs.openobserve`, not this package. Though it's fixed by now, so updating this PR should fix the eval result.
