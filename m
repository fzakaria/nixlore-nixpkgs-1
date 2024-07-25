From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 25 Jul 2024 19:56:23 +0000
Message-ID: <328258.rc1692044408@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692024980@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692024980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1692044408
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lm-format-enforcer/default.nix b/pkgs/development/python-modules/lm-format-enforcer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    interegular
> +    pydantic
> +    pyyaml
> +  ];
> +
> +  doCheck = false; # most tests require internet access
> +
> +  pythonImportChecks = [ "lmformatenforcer" ];

I blame nix for this one, because the inputs didn't change this didn't rebuild when I test it locally.
