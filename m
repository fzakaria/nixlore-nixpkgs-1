From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Sat, 23 Nov 2024 16:37:18 +0000
Message-ID: <355629.rc1855223191@nixpkgs.nixlore.dev>
In-Reply-To: <355629.patch.cd814f690701@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.patch.cd814f690701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1855223191
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sdformat/13.nix b/pkgs/development/libraries/sdformat/13.nix
> @@ -0,0 +1,15 @@
> [...]
> +
> +(callPackage ./generic.nix {
> +  gz-cmake = gz-cmake_3;
> +  gz-utils = gz-utils_2;
> +  gz-math = gz-math_7;
> +})
> +  {
> +    version = "13.8.0";

```suggestion
    version = "13.8.0";
    hash = "sha256-cqg03I/hd4Pxlawk0wojsWUAScw0NxagHWHvWbEj1Yk=";
```
