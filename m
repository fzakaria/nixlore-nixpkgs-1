From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.28.15 -> 3.34.4
Date: Fri, 15 Mar 2024 16:50:50 +0000
Message-ID: <296119.rc1526571430@nixpkgs.nixlore.dev>
In-Reply-To: <296119.patch.825b40b8c630@nixpkgs.nixlore.dev>
References: <296119@nixpkgs.nixlore.dev> <296119.patch.825b40b8c630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296119#discussion_r1526571430
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -76,14 +77,14 @@ let
>      urllib3
>    ];
>  in mkDerivation rec {
> -  version = "3.28.15";
> -  pname = "qgis-ltr-unwrapped";
> +  version = "3.34.4";
> +  pname = "qgis-unwrapped";

```suggestion
  pname = "qgis-ltr-unwrapped";
```
