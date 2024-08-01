From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.fasthtml: 0.2.1; python312Packages.fastlite: 0.0.7; python312Packages.sqlite-minutils: init 3.36.0.post4-unstable-2024-07-22
Date: Thu, 01 Aug 2024 01:40:39 +0000
Message-ID: <331387.rc1699280479@nixpkgs.nixlore.dev>
In-Reply-To: <331387.patch.8bf11ecf2ce9@nixpkgs.nixlore.dev>
References: <331387@nixpkgs.nixlore.dev> <331387.patch.8bf11ecf2ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331387#discussion_r1699280479
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fasthtml/default.nix b/pkgs/development/python-modules/fasthtml/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    beautifulsoup4
> +  ];
> +
> +  pythonRelaxDeps = [ "fastcore" ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = {

Could you add `meta.homepage`?
Similarly, please add it to other packages.
