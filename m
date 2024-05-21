From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Tue, 21 May 2024 21:26:54 +0000
Message-ID: <291040.rc1608971657@nixpkgs.nixlore.dev>
In-Reply-To: <291040.rc1530045205@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev> <291040.rc1530045205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#discussion_r1608971657
X-GitHub-Login: TheOddler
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

It seems the names should be without an `_` then? That's what godot itself is doing, and seems nice to have it consistent.

The docs do indeed say `The pname attribute should be identical to the upstream package name.` (as linked above) but `should` is key here, and this feels like a [valid reason](https://datatracker.ietf.org/doc/html/rfc2119#section-4) for the extra number.
