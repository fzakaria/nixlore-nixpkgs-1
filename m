From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.skodaconnect: 1.3.8 -> 1.3.9
Date: Sat, 30 Dec 2023 11:17:16 +0000
Message-ID: <277110.rc1438562354@nixpkgs.nixlore.dev>
In-Reply-To: <277110.rc1437126612@nixpkgs.nixlore.dev>
References: <277110@nixpkgs.nixlore.dev> <277110.rc1437126612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277110#discussion_r1438562354
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skodaconnect/default.nix b/pkgs/development/python-modules/skodaconnect/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "skodaconnect";
> -  version = "1.3.8";
> +  version = "1.3.9";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

Thanks
