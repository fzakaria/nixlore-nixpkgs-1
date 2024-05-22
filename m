From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Wed, 22 May 2024 06:49:10 +0000
Message-ID: <312708.rc1609381950@nixpkgs.nixlore.dev>
In-Reply-To: <312708.rc1608223542@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.rc1608223542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1609381950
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

OK. I agree.
