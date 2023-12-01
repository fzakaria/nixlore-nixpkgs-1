From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.amazon-ion: 0.10.0 -> 0.11.2
Date: Fri, 01 Dec 2023 20:13:23 +0000
Message-ID: <270380.rc1412535931@nixpkgs.nixlore.dev>
In-Reply-To: <270380.rc1406609848@nixpkgs.nixlore.dev>
References: <270380@nixpkgs.nixlore.dev> <270380.rc1406609848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270380#discussion_r1412535931
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -1,54 +1,69 @@
> [...]
> +  version = "0.11.2";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";
>  
> -  # test vectors require git submodule
>    src = fetchFromGitHub {
>      owner = "amzn";

Thanks, changed.
