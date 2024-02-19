From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] More Python 3.12 enablement (home-assistant edition)
Date: Mon, 19 Feb 2024 18:02:31 +0000
Message-ID: <289893.rc1494897988@nixpkgs.nixlore.dev>
In-Reply-To: <289893.rc1494330193@nixpkgs.nixlore.dev>
References: <289893@nixpkgs.nixlore.dev> <289893.rc1494330193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289893#discussion_r1494897988
X-GitHub-Login: mweinelt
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

Feel free to send a PR.
