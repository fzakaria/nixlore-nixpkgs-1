From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 13 Nov 2024 00:59:42 +0000
Message-ID: <355506.rc1839111139@nixpkgs.nixlore.dev>
In-Reply-To: <355506.patch.60cde9e4b9f2@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.patch.60cde9e4b9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1839111139
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel-yaml-string/default.nix b/pkgs/development/python-modules/ruamel-yaml-string/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  pythonImportsCheck = [ "ruamel.yaml.string" ];
> +
> +  meta = with lib; {
> +    description = "add dump_to_string/dumps method that returns YAML document as string";
> +    homepage = "";
> +    license = licenses.mit;
> +    maintainers = [ ];

Please add yourself.
