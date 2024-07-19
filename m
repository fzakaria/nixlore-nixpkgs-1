From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 19 Jul 2024 09:43:05 +0000
Message-ID: <328258.rc1684132470@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683553416@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683553416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1684132470
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lm-format-enforcer/default.nix b/pkgs/development/python-modules/lm-format-enforcer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pyyaml,
> +  poetry-core
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "lm-format-enforcer";
> +  version = "0.10.4";
> +  format = "pyproject";

`pyproject = true`
