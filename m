From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nimfa: fix build
Date: Tue, 10 Dec 2024 12:17:37 +0000
Message-ID: <363065.rc1877994985@nixpkgs.nixlore.dev>
In-Reply-To: <363065.patch.b44f376683e9@nixpkgs.nixlore.dev>
References: <363065@nixpkgs.nixlore.dev> <363065.patch.b44f376683e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363065#discussion_r1877994985
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimfa/default.nix b/pkgs/development/python-modules/nimfa/default.nix
> @@ -6,33 +6,42 @@
> [...]
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nimfa";
>    version = "1.4.0";
> -  format = "setuptools";
> +  setuptools = true;

TIL
