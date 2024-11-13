From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 13 Nov 2024 00:51:27 +0000
Message-ID: <355506.rc1839101843@nixpkgs.nixlore.dev>
In-Reply-To: <355506.patch.52ffcb6cd485@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.patch.52ffcb6cd485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1839101843
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [ "rpack" ];
> +
> +  meta = with lib; {
> +    description = "Pack a set of rectangles into a bounding box with minimum area";
> +    homepage = "https://github.com/Penlect/rectangle-packer";
> +    license = licenses.mit;
> +    maintainers = [ ];

Please add yourself.
