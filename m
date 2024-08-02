From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.1.8 -> 0.2.1
Date: Fri, 02 Aug 2024 00:55:38 +0000
Message-ID: <331635.rc1701055091@nixpkgs.nixlore.dev>
In-Reply-To: <331635.patch.da6dfd6203f1@nixpkgs.nixlore.dev>
References: <331635@nixpkgs.nixlore.dev> <331635.patch.da6dfd6203f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331635#discussion_r1701055091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
> @@ -6,26 +6,26 @@
> [...]
>          --replace-fail 'opencv-python' 'opencv'
>    '';
>  
>  
>    pythonRelaxDeps = [ "torchvision" ];
>  
> -  build-system = with python3Packages; [ setuptools ];
> +  build-system = with python3Packages; [ setuptools_scm ];

`setuptools_scm` was not declared. Fix.
