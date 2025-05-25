From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py3status: 3.61 -> 3.62
Date: Sun, 25 May 2025 02:29:48 +0000
Message-ID: <410562.rc2106066046@nixpkgs.nixlore.dev>
In-Reply-To: <410562.patch.e701d3803df2@nixpkgs.nixlore.dev>
References: <410562@nixpkgs.nixlore.dev> <410562.patch.e701d3803df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410562#discussion_r2106066046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
> @@ -27,12 +27,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-CL7bD+w8F59aVHAC9k4yG0qaSqJZdkFdEDKkyKkCBTs=";
> +    hash = "sha256-8+1uj6ZL0BBxVUkiZf29bmN4adAbFmFHYbqkJvm9Y4I=";
>    };
>  
>    nativeBuildInputs = [

Put hatchling into `build-system` instead.
