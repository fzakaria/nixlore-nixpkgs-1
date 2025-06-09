From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 09 Jun 2025 15:35:42 +0000
Message-ID: <415184.rc2135955650@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2135955650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -20,14 +23,24 @@ buildPythonPackage rec {
> [...]
>  
>    pythonImportsCheck = [ "tkinter_gl" ];
>  
>    meta = {
>      description = "Base class for GL rendering surfaces in tkinter";
> -    changelog = "https://github.com/3-manifolds/tkinter_gl/releases/tag/${src.tag}";
>      homepage = "https://github.com/3-manifolds/tkinter_gl";
> +    changelog = "https://github.com/3-manifolds/tkinter_gl/releases/tag/${src.tag}";

Don't move this
