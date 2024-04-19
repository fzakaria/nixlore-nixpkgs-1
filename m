From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.33.0 -> 0.34.0
Date: Fri, 19 Apr 2024 16:22:32 +0000
Message-ID: <305270.rc1572627421@nixpkgs.nixlore.dev>
In-Reply-To: <305270.rc1572433413@nixpkgs.nixlore.dev>
References: <305270@nixpkgs.nixlore.dev> <305270.rc1572433413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305270#discussion_r1572627421
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ducc0";
> -  version = "0.33.0";
> +  version = "0.34.0";
>    format = "setuptools";

Thank you for your comment! I implemented the change as proposed and made the overall formatting compatible with `nixfmt-rfc-style`.
