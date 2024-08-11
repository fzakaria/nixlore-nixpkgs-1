From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jinja2-strcase: init at 0.0.2
Date: Sun, 11 Aug 2024 01:39:13 +0000
Message-ID: <332802.rc1712858719@nixpkgs.nixlore.dev>
In-Reply-To: <332802.rc1706920343@nixpkgs.nixlore.dev>
References: <332802@nixpkgs.nixlore.dev> <332802.rc1706920343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332802#discussion_r1712858719
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-strcase/default.nix b/pkgs/development/python-modules/jinja2-strcase/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeCheckInputs = [
> +    freezegun
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "jinja2_strcase" ];
> +
> +  doCheck = false;

OK, the upstream doesn't have tests. Could you leave a comment that there is no test?
