From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Thu, 11 Jul 2024 14:00:54 +0000
Message-ID: <325901.rc1674071187@nixpkgs.nixlore.dev>
In-Reply-To: <325901.r2171994974@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev> <325901.r2171994974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1674071187
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, python-dateutil
> +, regex
> +, requests
> +, setuptools
> +}:
> +buildPythonPackage rec {
> +  pname = "beanprice";
> +  version = "0-unstable-2024-06-19";

```suggestion
  version = "1.2.1-unstable-2024-06-19";
```
https://github.com/beancount/beanprice/blob/e894c9182f4d16f9a46ccb87bdaeca1a7dede040/setup.py#L12
