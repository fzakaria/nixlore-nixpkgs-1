From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmesh: init at 11.0.0
Date: Sun, 23 Jun 2024 04:36:16 +0000
Message-ID: <321893.rc1649899916@nixpkgs.nixlore.dev>
In-Reply-To: <321893.rc1649896265@nixpkgs.nixlore.dev>
References: <321893@nixpkgs.nixlore.dev> <321893.rc1649896265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321893#discussion_r1649899916
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23555,6 +23555,8 @@ with pkgs;
>  
>    openjpeg = callPackage ../development/libraries/openjpeg { };
>  
> +  openmesh = callPackage ../development/libraries/openmesh { };

Thanks for your much quick review. I'm a bit confused since this is my first time adding a new package. Should I move `openmesh` from `development/libraries` to `pkgs/by-name/op`? I placed it there because some development libraries, like `openvdb`, were also placed there.
