From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update py3dns
Date: Fri, 25 Oct 2024 18:11:54 +0000
Message-ID: <351242.rc1817164783@nixpkgs.nixlore.dev>
In-Reply-To: <351242.patch.6a06432e6d3d@nixpkgs.nixlore.dev>
References: <351242@nixpkgs.nixlore.dev> <351242.patch.6a06432e6d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351242#discussion_r1817164783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11224,7 +11224,7 @@ self: super: with self; {
>  
>    pydmd = callPackage ../development/python-modules/pydmd { };
>  
> -  pydns = callPackage ../development/python-modules/py3dns { };
> +  py3dns = callPackage ../development/python-modules/py3dns { };

Add an alias for the old name to python-aliases.nix
