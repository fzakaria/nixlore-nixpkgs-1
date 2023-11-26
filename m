From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.simpful: 2.11.0 -> 2.11.1
Date: Sun, 26 Nov 2023 10:13:25 +0000
Message-ID: <268814.rc1405369352@nixpkgs.nixlore.dev>
In-Reply-To: <268814.rc1399808344@nixpkgs.nixlore.dev>
References: <268814@nixpkgs.nixlore.dev> <268814.rc1399808344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268814#discussion_r1405369352
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpful/default.nix b/pkgs/development/python-modules/simpful/default.nix
> @@ -22,7 +22,7 @@ buildPythonPackage rec {
>      owner = "aresio";
>      repo = pname;
>      rev = "refs/tags/${version}";
> -    hash = "sha256-1CU/Iz83CKRx7dsOTGfdJm98TUfc2kxCHKIEUXP36HQ=";
> +    hash = "sha256-54WkKnPB3xA2CaOpmasqxgDoga3uAqoC1nOivytXmGY=";
>    };
>  
>    # patch dated use of private matplotlib interface

Thanks, fixed.
