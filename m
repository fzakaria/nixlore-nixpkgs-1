From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.prometheus-pandas: init at 0.3.2
Date: Wed, 01 Nov 2023 13:21:19 +0000
Message-ID: <264268.rc1378796129@nixpkgs.nixlore.dev>
In-Reply-To: <264268.patch.6583bd180ce5@nixpkgs.nixlore.dev>
References: <264268@nixpkgs.nixlore.dev> <264268.patch.6583bd180ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264268#discussion_r1378796129
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-pandas/default.nix b/pkgs/development/python-modules/prometheus-pandas/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, matplotlib
> +, numpy
> +, pandas
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "prometheus-pandas";

```suggestion
  pname = "prometheus-pandas";
```
We usually use two space indent.
