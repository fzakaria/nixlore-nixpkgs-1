From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomarkdoc: init at 1.1.0
Date: Tue, 16 Jan 2024 01:13:20 +0000
Message-ID: <279440.rc1452834232@nixpkgs.nixlore.dev>
In-Reply-To: <279440.r1822391968@nixpkgs.nixlore.dev>
References: <279440@nixpkgs.nixlore.dev> <279440.r1822391968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279440#discussion_r1452834232
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28404,6 +28404,8 @@ with pkgs;
>  
>    goimports-reviser = callPackage ../development/tools/goimports-reviser { };
>  
> +  gomarkdoc = callPackage ../development/tools/gomarkdoc {};

```suggestion
  gomarkdoc = callPackage ../development/tools/gomarkdoc { };
````
formatting nit. 

you don't have to do this now but in the future you can just put the package into `pkgs/by-name` and it will be picked up automatically
