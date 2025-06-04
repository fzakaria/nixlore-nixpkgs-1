From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Wed, 04 Jun 2025 05:06:32 +0000
Message-ID: <413747.rc2125647567@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2125647567
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    tabulate
> +    types-tabulate
> +    ffmpeg-python
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "conjure-python-client"
> +  ];

can remove this once the api packages are updated
