From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Tue, 19 Mar 2024 19:14:34 +0000
Message-ID: <291040.rc1530951910@nixpkgs.nixlore.dev>
In-Reply-To: <291040.rc1530045205@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev> <291040.rc1530045205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#discussion_r1530951910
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

Hmm, I originally thought that as well, but wanted to keep it similar to Godot. I'll check to see if I can find an issue/PR where that was discussed to see why that was chosen.
