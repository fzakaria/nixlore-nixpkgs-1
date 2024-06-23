From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmesh: init at 11.0.0
Date: Sun, 23 Jun 2024 04:26:42 +0000
Message-ID: <321893.rc1649896265@nixpkgs.nixlore.dev>
In-Reply-To: <321893@nixpkgs.nixlore.dev>
References: <321893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321893#discussion_r1649896265
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23555,6 +23555,8 @@ with pkgs;
>  
>    openjpeg = callPackage ../development/libraries/openjpeg { };
>  
> +  openmesh = callPackage ../development/libraries/openmesh { };

`openmesh` should go under `pkgs/by-name/op/`
