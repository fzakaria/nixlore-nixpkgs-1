From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Tue, 16 Jul 2024 14:34:05 +0000
Message-ID: <326398.rc1679533641@nixpkgs.nixlore.dev>
In-Reply-To: <326398.rc1678001285@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.rc1678001285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1679533641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3974,8 +3974,6 @@ self: super: with self; {
>      inherit (pkgs.darwin.apple_sdk.frameworks) Security;
>    };
>  
> -  etebase-server = callPackage ../servers/etebase { };

We always add an entry there except for extra versions. Then we can also drop the release notes entry.
