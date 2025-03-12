From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Wed, 12 Mar 2025 22:56:04 +0000
Message-ID: <382551.rc1992404620@nixpkgs.nixlore.dev>
In-Reply-To: <382551.rc1991905560@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.rc1991905560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1992404620
X-GitHub-Login: GaetanLepage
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

Thanks for asking, but anyway, harcoding `src.rev` prevents us from relying on automatic updates.
