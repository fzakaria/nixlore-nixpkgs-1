From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 10:39:26 +0000
Message-ID: <388941.rc1988937591@nixpkgs.nixlore.dev>
In-Reply-To: <388941.rc1988882707@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev> <388941.rc1988882707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#discussion_r1988937591
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -1,17 +1,22 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "ducc0";
> -  version = "0.36.0";
> +  version = "0.37.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

thanks - will change
