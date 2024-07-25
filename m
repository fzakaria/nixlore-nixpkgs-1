From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 25 Jul 2024 20:18:13 +0000
Message-ID: <328258.rc1692065396@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692023441@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692023441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1692065396
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lm-format-enforcer/default.nix b/pkgs/development/python-modules/lm-format-enforcer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  build-system = [ poetry-core ];
> +
> +  propagatedBuildInputs = [
> +    interegular
> +    pydantic
> +    pyyaml
> +  ];

Also we're hoping to stop using references (nix-support/propagated-build-inputs) for python deps eventually, to reduce # rebuilds
