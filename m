From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 13 Nov 2024 00:49:25 +0000
Message-ID: <355506.rc1839100362@nixpkgs.nixlore.dev>
In-Reply-To: <355506.patch.12a699c40a8d@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.patch.12a699c40a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1839100362
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "tests/test_pdk.py"
> +  ];
> +
> +  meta = with lib; {
> +    description = "KLayout API implementation of gdsfactory";
> +    homepage = "https://github.com/gdsfactory/kfactory";
> +    license = licenses.mit;
> +    maintainers = [ ];

Please add yourself.
