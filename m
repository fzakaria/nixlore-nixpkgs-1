From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.anova-wifi: init at 0.10.3
Date: Thu, 14 Dec 2023 13:22:50 +0000
Message-ID: <274149.rc1426713026@nixpkgs.nixlore.dev>
In-Reply-To: <274149.patch.7e6bc49753eb@nixpkgs.nixlore.dev>
References: <274149@nixpkgs.nixlore.dev> <274149.patch.7e6bc49753eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274149#discussion_r1426713026
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anova-wifi/default.nix b/pkgs/development/python-modules/anova-wifi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    aiohttp
> +    sensor-state-data
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +    pytest-cov

Patch out `--cov` arguments here https://github.com/Lash-L/anova_wifi/blob/main/pyproject.toml#L49.

We don't care one bit about test coverage.
