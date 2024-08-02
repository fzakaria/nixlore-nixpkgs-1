From: "daspositioned" <daspositioned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.1.8 -> 0.2.1
Date: Fri, 02 Aug 2024 10:01:32 +0000
Message-ID: <331635.rc1701632168@nixpkgs.nixlore.dev>
In-Reply-To: <331635.rc1701055091@nixpkgs.nixlore.dev>
References: <331635@nixpkgs.nixlore.dev> <331635.rc1701055091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331635#discussion_r1701632168
X-GitHub-Login: daspositioned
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

You're right, and I was sure I tested this exact configuration multiple times... No idea what went wrong there.
