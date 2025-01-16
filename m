From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Thu, 16 Jan 2025 16:18:07 +0000
Message-ID: <355506.rc1918837528@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1916434558@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1916434558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1918837528
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdsfactory/default.nix b/pkgs/development/python-modules/gdsfactory/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  # tests require >32GB of RAM
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "gdsfactory" ];
> +
> +  meta = with lib; {
> +    description = "python library to generate GDS layouts";

Thanks for the review. I'll fix this locally and push updated commits.
