From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nodriver 0.36 -> 0.37
Date: Thu, 19 Sep 2024 05:06:09 +0000
Message-ID: <341967.rc1766164646@nixpkgs.nixlore.dev>
In-Reply-To: <341967.rc1759962660@nixpkgs.nixlore.dev>
References: <341967@nixpkgs.nixlore.dev> <341967.rc1759962660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341967#discussion_r1766164646
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nodriver/default.nix b/pkgs/development/python-modules/nodriver/default.nix
> @@ -11,14 +11,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "ultrafunkamsterdam";
>      repo = "nodriver";
> -    rev = "e630abfc5dce2023966a61cec739348b18bd465d";
> -    hash = "sha256-pUWvHcsEPbRob5DDXBFOzqonSWigNPnPUHIu9omzYII=";
> +    rev = "1bb6003c7f0db4d3ec05fdf3fc8c8e0804260103";

> I can switch this to fetchPyPi as well, since there are no tests anyways

Sounds like a good idea.
