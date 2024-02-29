From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] More Python 3.12 enablement (home-assistant edition)
Date: Thu, 29 Feb 2024 15:54:24 +0000
Message-ID: <289893.rc1507810610@nixpkgs.nixlore.dev>
In-Reply-To: <289893.rc1494330193@nixpkgs.nixlore.dev>
References: <289893@nixpkgs.nixlore.dev> <289893.rc1494330193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289893#discussion_r1507810610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
> @@ -66,6 +66,10 @@ buildPythonPackage rec {
>      pytest-xdist
>    ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
>  
> +  pytestFlagsArray = [
> +    "-W" "ignore::DeprecationWarning"

#292350
