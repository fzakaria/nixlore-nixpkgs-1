From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother-ql: apply patch for PIL
Date: Mon, 18 Dec 2023 19:33:25 +0000
Message-ID: <273044.rc1430569438@nixpkgs.nixlore.dev>
In-Reply-To: <273044.rc1422399981@nixpkgs.nixlore.dev>
References: <273044@nixpkgs.nixlore.dev> <273044.rc1422399981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273044#discussion_r1430569438
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
> @@ -25,6 +26,14 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # Make compatible with recent PIL library
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/pklaus/brother_ql/pull/143.patch";
> +      hash = "sha256-w4p64dHn08tqT6/gDPpupIf08yQe8oOm9ItCMaPe2cc=";
> +    })
> +  ];

Thanks!
