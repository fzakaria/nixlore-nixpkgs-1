From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Mon, 25 Nov 2024 12:40:13 +0000
Message-ID: <355122.rc1856549455@nixpkgs.nixlore.dev>
In-Reply-To: <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1856549455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -1,27 +1,48 @@
> [...]
> +    owner = "brunodutertre";
> +    repo = "glucose-syrup";
> +    rev = "0bb2afd3b9baace6981cbb8b4a1c7683c44968b7";
> +    hash = "sha256-+KrnXEJe7ApSuj936T615DaXOV+C2LlRxc213fQI+Q4=";
> +  };
> +
> +  srccadical =
> +    (cadical.override {

This interface of the package is a bit ugly... https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/cadical/package.nix#L2
