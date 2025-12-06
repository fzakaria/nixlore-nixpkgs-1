From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Sat, 06 Dec 2025 18:08:52 +0000
Message-ID: <355835.rc2595221782@nixpkgs.nixlore.dev>
In-Reply-To: <355835.patch.a488b52c8ff0@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.patch.a488b52c8ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r2595221782
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4888,6 +4890,8 @@ self: super: with self; {
>  
>    fritzconnection = callPackage ../development/python-modules/fritzconnection { };
>  
> +  froide = toPythonModule (pkgs.froide.override { python3Packages = self; });

Why??? Removing in https://github.com/NixOS/nixpkgs/pull/468487.
