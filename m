From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gst_all_1.*,python3Packages.gst-python: 1.22.7 -> 1.22.8
Date: Sun, 24 Dec 2023 19:44:07 +0000
Message-ID: <276074.rc1435872361@nixpkgs.nixlore.dev>
In-Reply-To: <276074.patch.8bf40f427761@nixpkgs.nixlore.dev>
References: <276074@nixpkgs.nixlore.dev> <276074.patch.8bf40f427761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276074#discussion_r1435872361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -14,15 +14,15 @@
> [...]
> +  version = "1.22.8";
>  
>    format = "other";
>  
>    outputs = [ "out" "dev" ];
>  
>    src = fetchurl {
>      url = "${meta.homepage}/src/gst-python/${pname}-${version}.tar.xz";

#276530
