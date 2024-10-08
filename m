From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pynitrokey: 0.4.50 -> 0.6.0
Date: Tue, 08 Oct 2024 16:06:15 +0000
Message-ID: <346709.rc1792152517@nixpkgs.nixlore.dev>
In-Reply-To: <346709.rc1790284221@nixpkgs.nixlore.dev>
References: <346709@nixpkgs.nixlore.dev> <346709.rc1790284221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346709#discussion_r1792152517
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage {
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-BIBwIYxoUcK7E69REcu/qmrpNlyYwnA7Im3iRSsWlnA=";
> +    hash = "sha256-pY6ATORZDPGRnkN6dse1s/DzQRpplDbPAGUHU4E7U9M=";
>    };
>  
>    propagatedBuildInputs = [

Should `installShellFiles` also be moved to `build-system` or should it remain in `nativeBuildInputs`? I moved it for the moment, but please let me know if that is wrong.
