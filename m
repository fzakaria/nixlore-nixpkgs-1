From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.allantools: init at 2024.06
Date: Mon, 07 Jul 2025 18:49:44 +0000
Message-ID: <415492.rc2190814941@nixpkgs.nixlore.dev>
In-Reply-To: <415492.patch.585d6757bce1@nixpkgs.nixlore.dev>
References: <415492@nixpkgs.nixlore.dev> <415492.patch.585d6757bce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415492#discussion_r2190814941
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allantools/default.nix b/pkgs/development/python-modules/allantools/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pythonImportsCheck = [
> +    "allantools"
> +  ];
> +
> +  meta = {
> +    description = "Allan deviation and related time & frequency statistics library in Python";
> +    homepage = "https://github.com/aewallin/allantools";
> +    license = lib.licenses.lgpl3Only;

https://github.com/aewallin/allantools/blob/3c286dcf3b1188049fa23ee3836fe0bd5c7c011c/allantools/plot.py#L19 says it's "or later"
