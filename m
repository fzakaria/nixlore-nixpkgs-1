From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.flowmc: init at 0.3.4
Date: Wed, 10 Jul 2024 22:12:40 +0000
Message-ID: <326141.rc1673110507@nixpkgs.nixlore.dev>
In-Reply-To: <326141.rc1672606611@nixpkgs.nixlore.dev>
References: <326141@nixpkgs.nixlore.dev> <326141.rc1672606611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326141#discussion_r1673110507
X-GitHub-Login: GaetanLepage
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

I think that this project is licensed under Apache 2.0.
This MIT mention looks like a `setup.py` copy-paste to me...

@RobertTLange, could you please confirm what is the license of `evosax` ?
