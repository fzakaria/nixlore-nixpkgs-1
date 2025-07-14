From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-six: init at 1.17.0.20250515
Date: Mon, 14 Jul 2025 15:16:46 +0000
Message-ID: <417881.rc2205193989@nixpkgs.nixlore.dev>
In-Reply-To: <417881.patch.d6afa5b5bd70@nixpkgs.nixlore.dev>
References: <417881@nixpkgs.nixlore.dev> <417881.patch.d6afa5b5bd70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417881#discussion_r2205193989
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-six/default.nix b/pkgs/development/python-modules/types-six/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    pname = "types_six";
> +    inherit version;
> +    hash = "sha256-9PfwOYy3kwTog5czbmQrFelvvqz1uW12Jdo2awadLRg=";
> +  };
> +

Applied.
