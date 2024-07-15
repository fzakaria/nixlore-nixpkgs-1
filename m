From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Mon, 15 Jul 2024 19:41:07 +0000
Message-ID: <326398.rc1678307154@nixpkgs.nixlore.dev>
In-Reply-To: <326398.rc1678001285@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.rc1678001285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1678307154
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3974,8 +3974,6 @@ self: super: with self; {
>      inherit (pkgs.darwin.apple_sdk.frameworks) Security;
>    };
>  
> -  etebase-server = callPackage ../servers/etebase { };

Can you explain why? We have an agreement between both maintainers of the package, @felschr and myself, to drop the python package. Are you using it?
