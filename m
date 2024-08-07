From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jinja2-strcase: init at 0.0.2
Date: Wed, 07 Aug 2024 12:37:31 +0000
Message-ID: <332802.rc1706926270@nixpkgs.nixlore.dev>
In-Reply-To: <332802.patch.8481559208eb@nixpkgs.nixlore.dev>
References: <332802@nixpkgs.nixlore.dev> <332802.patch.8481559208eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332802#discussion_r1706926270
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-strcase/default.nix b/pkgs/development/python-modules/jinja2-strcase/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/marchmiel/jinja2-strcase";
> +    description = "A package for converting string case in Jinja2 templates";
> +    license = licenses.mit;
> +    maintainers = [ ];

Please add yourself as a maintainer.
