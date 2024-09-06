From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.7.2 -> 2.8.0
Date: Fri, 06 Sep 2024 11:55:08 +0000
Message-ID: <340015.rc1746999350@nixpkgs.nixlore.dev>
In-Reply-To: <340015.patch.266ce052d3f9@nixpkgs.nixlore.dev>
References: <340015@nixpkgs.nixlore.dev> <340015.patch.266ce052d3f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340015#discussion_r1746999350
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pdal/default.nix b/pkgs/development/libraries/pdal/default.nix
> @@ -28,19 +28,15 @@
> [...]
> +  version = "2.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "PDAL";
>      repo = "PDAL";
>      rev = finalAttrs.version;
> -    sha256 = "sha256-ukBZLr/iyYQ68sv9JWrR4YP0ahHfGhytgcWKPzrF3Ps=";
> +    sha256 = "sha256-VHcUyYADmNzxZ+Ix56TNuaP9wG+vRlEl71cNM0uMaHg=";

```suggestion
    hash = "sha256-VHcUyYADmNzxZ+Ix56TNuaP9wG+vRlEl71cNM0uMaHg=";
```
