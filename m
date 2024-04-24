From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundconverter: 4.0.3 -> 4.0.5
Date: Wed, 24 Apr 2024 16:40:28 +0000
Message-ID: <306447.rc1578209106@nixpkgs.nixlore.dev>
In-Reply-To: <306447.rc1577298964@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev> <306447.rc1577298964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447#discussion_r1578209106
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    python3Packages.setuptools
> +    python3Packages.pygobject3
> +  ];
> +
> +  nativeCheckInputs = [ xvfb-run ];
> +
> +  postPatch = ''
> +    substituteInPlace  bin/soundconverter --replace \

Fixed
