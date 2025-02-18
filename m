From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mayavi: fix build, pin to numpy_1
Date: Tue, 18 Feb 2025 07:09:39 +0000
Message-ID: <382970.rc1959179767@nixpkgs.nixlore.dev>
In-Reply-To: <382970.rc1959178503@nixpkgs.nixlore.dev>
References: <382970@nixpkgs.nixlore.dev> <382970.rc1959178503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382970#discussion_r1959179767
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
> @@ -59,5 +59,6 @@ buildPythonPackage rec {
>      license = licenses.bsdOriginal;
>      maintainers = with maintainers; [ ];
>      mainProgram = "mayavi2";
> +    broken = stdenv.hostPlatform.isDarwin;

i thought i did :-)
