From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Tue, 21 May 2024 12:14:33 +0000
Message-ID: <312708.rc1608223542@nixpkgs.nixlore.dev>
In-Reply-To: <312708.patch.0262b1e06e44@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.patch.0262b1e06e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1608223542
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2360,6 +2360,8 @@ self: super: with self; {
>  
>    collidoscope = callPackage ../development/python-modules/collidoscope { };
>  
> +  color-operations = callPackage ../development/python-modules/color-operations { };

What about changing the package name to `rio-color-operations` ?
