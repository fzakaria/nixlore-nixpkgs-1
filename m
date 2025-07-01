From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Tue, 01 Jul 2025 23:31:59 +0000
Message-ID: <420916.rc2178720916@nixpkgs.nixlore.dev>
In-Reply-To: <420916.rc2178129693@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev> <420916.rc2178129693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#discussion_r2178720916
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
> @@ -20,14 +20,16 @@
>  
>  buildPythonPackage rec {
>    pname = "ase";
> -  version = "3.25.0";
> +  version = "3.25.0-unstable-2025-06-24";
>    pyproject = true;
>  
>    disabled = isPy27;

Done
