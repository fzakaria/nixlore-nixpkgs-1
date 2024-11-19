From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.term-image: fix build
Date: Tue, 19 Nov 2024 09:23:17 +0000
Message-ID: <356680.rc1847967523@nixpkgs.nixlore.dev>
In-Reply-To: <356680.rc1845401124@nixpkgs.nixlore.dev>
References: <356680@nixpkgs.nixlore.dev> <356680.rc1845401124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356680#discussion_r1847967523
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
> @@ -35,6 +35,12 @@ buildPythonPackage rec {
>      urwid = [ urwid ];
>    };
>  
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];

> The [manual section](https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook) doesn’t mention that and it’s always added to nativeBuildInputs in the examples. Should the manual be updated?

See the unstable document.
