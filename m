From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.grad-cam: 1.5.0 -> 1.5.2
Date: Fri, 07 Jun 2024 19:59:24 +0000
Message-ID: <317960.rc1631635868@nixpkgs.nixlore.dev>
In-Reply-To: <317960.rc1631633427@nixpkgs.nixlore.dev>
References: <317960@nixpkgs.nixlore.dev> <317960.rc1631633427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317960#discussion_r1631635868
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grad-cam/default.nix b/pkgs/development/python-modules/grad-cam/default.nix
> @@ -17,24 +18,31 @@
> [...]
>    postPatch = ''
>      substituteInPlace requirements.txt\
>        --replace "opencv-python" "opencv"
>    '';
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [
> +    pythonRelaxDepsHook

Done
