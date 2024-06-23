From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmesh: init at 11.0.0
Date: Sun, 23 Jun 2024 04:37:50 +0000
Message-ID: <321893.rc1649901027@nixpkgs.nixlore.dev>
In-Reply-To: <321893.rc1649896265@nixpkgs.nixlore.dev>
References: <321893@nixpkgs.nixlore.dev> <321893.rc1649896265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321893#discussion_r1649901027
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

Yes so the resulting path is `pkgs/by-name/op/openmesh`. It is recommended that new packages go into `by-name` and they are automatically imported so no need to have the line referenced in this review.
