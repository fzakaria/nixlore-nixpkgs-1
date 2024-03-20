From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mozjpeg-lossless-optimization: init at 1.1.3
Date: Wed, 20 Mar 2024 00:31:50 +0000
Message-ID: <297297.rc1531317578@nixpkgs.nixlore.dev>
In-Reply-To: <297297.patch.07f46d0e7d0c@nixpkgs.nixlore.dev>
References: <297297@nixpkgs.nixlore.dev> <297297.patch.07f46d0e7d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297297#discussion_r1531317578
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7487,6 +7487,8 @@ self: super: with self; {
>  
>    mox3 = callPackage ../development/python-modules/mox3 { };
>  
> +  mozjpeg-lossless-optimization = ../development/python-modules/mozjpeg-lossless-optimization {};

```suggestion
  mozjpeg-lossless-optimization = callPackage ../development/python-modules/mozjpeg-lossless-optimization { };
```
