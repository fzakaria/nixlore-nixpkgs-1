From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Tue, 19 Mar 2024 09:52:05 +0000
Message-ID: <291040.rc1530045205@nixpkgs.nixlore.dev>
In-Reply-To: <291040.patch.471f48a215b6@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev> <291040.patch.471f48a215b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#discussion_r1530045205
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

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

`The pname attribute should be identical to the upstream package name.`
