From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nlpo3: init at 1.3.0
Date: Mon, 11 Nov 2024 21:49:28 +0000
Message-ID: <318279.rc1837244752@nixpkgs.nixlore.dev>
In-Reply-To: <318279.rc1836972092@nixpkgs.nixlore.dev>
References: <318279@nixpkgs.nixlore.dev> <318279.rc1836972092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318279#discussion_r1837244752
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  sourceRoot = "${src.name}/nlpo3-python";
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src sourceRoot;
> +    hash = "sha256-OWXD5t4Jg9/GLgwIvM1j4Ns5oFFaHWlZbGMh3cBsIQw=";
> +  };

thx, i love u
