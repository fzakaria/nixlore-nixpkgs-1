From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] molbar: init at 1.1.1
Date: Tue, 11 Jun 2024 09:44:15 +0000
Message-ID: <319027.rc1634547810@nixpkgs.nixlore.dev>
In-Reply-To: <319027.patch.fdb30ac70277@nixpkgs.nixlore.dev>
References: <319027@nixpkgs.nixlore.dev> <319027.patch.fdb30ac70277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319027#discussion_r1634547810
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5085,6 +5087,8 @@ self: super: with self; {
>  
>    gpsoauth = callPackage ../development/python-modules/gpsoauth { };
>  
> +  gpu4pyscf = callPackage ../development/python-modules/gpu4pyscf { };

This package is missing?
