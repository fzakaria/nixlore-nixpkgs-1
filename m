From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Wed, 12 Mar 2025 22:37:42 +0000
Message-ID: <382551.rc1992388841@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1991905560@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1991905560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1992388841
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -36,6 +33,9 @@ python3.pkgs.buildPythonPackage rec {
>      "typing_extensions"
>    ];
>  
> +  # No tests in the Pypi archive
> +  doCheck = false;

I asked the author some time ago and they said `v4.0.0a0` was built against the latest commit of the `version-two` branch, so `328a66e3c33307c69bbb73c5a3fb3131de0fda9b`
