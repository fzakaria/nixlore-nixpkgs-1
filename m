From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.flowmc: init at 0.3.4
Date: Wed, 10 Jul 2024 16:15:47 +0000
Message-ID: <326141.rc1672606611@nixpkgs.nixlore.dev>
In-Reply-To: <326141.patch.ab43e16f7d45@nixpkgs.nixlore.dev>
References: <326141@nixpkgs.nixlore.dev> <326141.patch.ab43e16f7d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326141#discussion_r1672606611
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "test_vision_fitness"
> +  ];
> +
> +  meta = {
> +    description = "Evolution Strategies in JAX";
> +    homepage = "https://github.com/RobertTLange/evosax";
> +    changelog = "https://github.com/RobertTLange/evosax/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.asl20;

We may need to ask upstream if it is an Apache or an MIT license.
https://github.com/RobertTLange/evosax/blob/v.0.1.6/CONTRIBUTING.md#any-contributions-you-make-will-be-under-the-mit-software-license
https://github.com/RobertTLange/evosax/blob/3c4f34828094e2b1e6798003190f10b67e2a4a9e/setup.py#L62
