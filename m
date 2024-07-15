From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendylan: remove
Date: Mon, 15 Jul 2024 10:27:07 +0000
Message-ID: <327304.rc1677614716@nixpkgs.nixlore.dev>
In-Reply-To: <327304.patch.a3f54798bd13@nixpkgs.nixlore.dev>
References: <327304@nixpkgs.nixlore.dev> <327304.patch.a3f54798bd13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327304#discussion_r1677614716
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11139,16 +11139,10 @@ with pkgs;
> [...]
> -    opendylan-bootstrap = opendylan_bin;
> -  };
> -
>    openfec = callPackage ../development/libraries/openfec { };
>  
>    ophis = python3Packages.callPackage ../development/compilers/ophis { };
>  
> -  opendylan_bin = callPackage ../development/compilers/opendylan/bin.nix { };

This also needs alias
