From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textnets: 0.9.3 -> 0.9.4
Date: Fri, 01 Mar 2024 16:44:41 +0000
Message-ID: <291938.rc1509251674@nixpkgs.nixlore.dev>
In-Reply-To: <291938.rc1509212713@nixpkgs.nixlore.dev>
References: <291938@nixpkgs.nixlore.dev> <291938.rc1509212713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291938#discussion_r1509251674
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -59,10 +63,22 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    # Test fails: These warnings break the build.
> +    "-W"
> +    "ignore::DeprecationWarning"
> +    "-W"
> +    "ignore::FutureWarning"

Thank you so much for your patient help. This is only my second nixpkgs PR to get to review.
