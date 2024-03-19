From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Tue, 19 Mar 2024 19:11:23 +0000
Message-ID: <291040.rc1530948571@nixpkgs.nixlore.dev>
In-Reply-To: <291040.rc1530045205@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev> <291040.rc1530045205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#discussion_r1530948571
X-GitHub-Login: kirillrdy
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

version will be appended, so you can have both installed `name=godot-3.3.1` and `name=godot-4.4.2`

I am not aware of any issues or reasons for changing `pname`
