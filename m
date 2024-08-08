From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Thu, 08 Aug 2024 14:49:23 +0000
Message-ID: <333058.rc1709681506@nixpkgs.nixlore.dev>
In-Reply-To: <333058.patch.bbdd87069f0e@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev> <333058.patch.bbdd87069f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#discussion_r1709681506
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6511,9 +6511,7 @@ self: super: with self; {
>  
>    k-diffusion = callPackage ../development/python-modules/k-diffusion { };
>  
> -  k5test = callPackage ../development/python-modules/k5test {
> -    inherit (pkgs) krb5 findutils;

This is exactly how it should be done.
