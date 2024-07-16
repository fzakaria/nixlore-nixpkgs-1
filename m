From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Tue, 16 Jul 2024 18:21:22 +0000
Message-ID: <326398.rc1679854244@nixpkgs.nixlore.dev>
In-Reply-To: <326398.rc1678001285@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.rc1678001285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1679854244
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

Ah right, sorry i misunderstood the suggestion at first. Should be fixed now?
