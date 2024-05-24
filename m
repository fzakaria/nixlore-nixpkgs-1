From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.nanobind: 1.9.2 -> 2.0.0
Date: Fri, 24 May 2024 09:20:55 +0000
Message-ID: <314119.rc1613164460@nixpkgs.nixlore.dev>
In-Reply-To: <314119.patch.c1cc67a913fd@nixpkgs.nixlore.dev>
References: <314119@nixpkgs.nixlore.dev> <314119.patch.c1cc67a913fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314119#discussion_r1613164460
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -18,25 +18,26 @@
> [...]
> +    hash = "sha256-yDFrhSIWywWw7ri5aHRPigi9ujDeazpJa4AVrkLx5BI=";
>      fetchSubmodules = true;
>    };
>  
>    disabled = pythonOlder "3.8";
>  
> -  nativeBuildInputs = [
> +  build-system = [

Thanks a lot for your cleanup and update! Could quickly explain to me why you did this change and what it implies? Many thanks :)
