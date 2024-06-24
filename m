From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simplicial: init at 1.0.1
Date: Mon, 24 Jun 2024 16:53:20 +0000
Message-ID: <297719.rc1651343459@nixpkgs.nixlore.dev>
In-Reply-To: <297719.patch.d083a9518221@nixpkgs.nixlore.dev>
References: <297719@nixpkgs.nixlore.dev> <297719.patch.d083a9518221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297719#discussion_r1651343459
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-o9YoswTthqW+xMrIrSMscRPnqz9A0EGQMXlbuIZ0OWE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +    pytestCheckHook

`pytestCheckHook` should be in `nativeCheckInputs`
