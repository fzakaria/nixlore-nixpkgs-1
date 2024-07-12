From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: 0.3.7 -> 0.3.8
Date: Fri, 12 Jul 2024 09:33:17 +0000
Message-ID: <326337.rc1675588349@nixpkgs.nixlore.dev>
In-Reply-To: <326337@nixpkgs.nixlore.dev>
References: <326337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326337#discussion_r1675588349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -68,7 +68,7 @@ buildPythonPackage rec {
>      hash = "sha256-eTVT1yowuDsajjceWojdUdX466FKneUt1i5QipBFdp4=";
>    };
>  
> -  pythonRelaxDeps = [ "orjson" ];
> +  pythonRelaxDeps = [ "orjson" "chroma-hnswlib" ];

Done in https://github.com/NixOS/nixpkgs/pull/326501
