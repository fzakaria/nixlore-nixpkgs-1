From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mmengine: 0.10.1 -> 0.10.3 + fix build
Date: Fri, 02 Feb 2024 14:42:44 +0000
Message-ID: <285804.rc1476147047@nixpkgs.nixlore.dev>
In-Reply-To: <285804.rc1476144146@nixpkgs.nixlore.dev>
References: <285804@nixpkgs.nixlore.dev> <285804.rc1476144146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285804#discussion_r1476147047
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
> @@ -20,16 +21,16 @@
>  
>  buildPythonPackage rec {
>    pname = "mmengine";
> -  version = "0.10.1";
> +  version = "0.10.3";
>    format = "setuptools";

Done !
