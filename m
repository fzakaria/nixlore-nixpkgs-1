From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.osmnx:_1.3.0_=E2=86=92_1.9.1?=
Date: Tue, 05 Mar 2024 20:07:30 +0000
Message-ID: <291273.rc1513424716@nixpkgs.nixlore.dev>
In-Reply-To: <291273.patch.dd5a189f6fca@nixpkgs.nixlore.dev>
References: <291273@nixpkgs.nixlore.dev> <291273.patch.dd5a189f6fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291273#discussion_r1513424716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmnx/default.nix b/pkgs/development/python-modules/osmnx/default.nix
> @@ -55,7 +60,7 @@ buildPythonPackage rec {
>    ];
>  
>    meta = with lib; {
> -    description = "A package to easily download, construct, project, visualize, and analyze complex street networks from OpenStreetMap with NetworkX.";
> +    description = "A package to easily download, construct, project, visualize, and analyze complex street networks from OpenStreetMap with NetworkX";

```suggestion
    description = "Package to easily download, construct, project, visualize, and analyze complex street networks from OpenStreetMap with NetworkX";
```
