From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Tue, 19 Mar 2024 19:06:39 +0000
Message-ID: <291040.rc1530943542@nixpkgs.nixlore.dev>
In-Reply-To: <291040.rc1530045205@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev> <291040.rc1530045205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#discussion_r1530943542
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdtoolkit_3/package.nix b/pkgs/by-name/gd/gdtoolkit_3/package.nix
> @@ -23,15 +22,15 @@ let
>    };
>  in
>  python.pkgs.buildPythonApplication rec {
> -  pname = "gdtoolkit";
> -  version = "3.3.1";
> +  pname = "gdtoolkit_3";

Since both versions of gdtoolkit may be in use, I followed what was chosen for Godot 3 and 4. There may be a better way to do this that I am missing, so please let me know if that is the case!

https://github.com/NixOS/nixpkgs/blob/614b4613980a522ba49f0d194531beddbb7220d3/pkgs/development/tools/godot/3/default.nix#L29
https://github.com/NixOS/nixpkgs/blob/614b4613980a522ba49f0d194531beddbb7220d3/pkgs/development/tools/godot/4/default.nix#L45
