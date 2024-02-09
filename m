From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 5.6.0 -> 5.12.1
Date: Fri, 09 Feb 2024 22:34:22 +0000
Message-ID: <287590.rc1484863694@nixpkgs.nixlore.dev>
In-Reply-To: <287590.patch.8e4e789bb589@nixpkgs.nixlore.dev>
References: <287590@nixpkgs.nixlore.dev> <287590.patch.8e4e789bb589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287590#discussion_r1484863694
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "5.9.1";
>  
>    src = fetchFromGitHub {
>      owner = "prisma";
>      repo = "prisma-engines";
>      rev = version;
> -    sha256 = "sha256-zyF2NAOPNJe23tIuOHalsvnYytALKZq8QY1L8EWJMno=";
> +    sha256 = "sha256-jvoe0JcgzwfjPHx1oCM5KxdoBcshzszZi6060O+2q8s=";

```suggestion
    hash = "sha256-jvoe0JcgzwfjPHx1oCM5KxdoBcshzszZi6060O+2q8s=";
```
