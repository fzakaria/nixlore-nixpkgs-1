From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stackprinter: init at 0.2.12
Date: Fri, 11 Jul 2025 02:39:56 +0000
Message-ID: <423924.rc2199357025@nixpkgs.nixlore.dev>
In-Reply-To: <423924.patch.6ee60ec750bd@nixpkgs.nixlore.dev>
References: <423924@nixpkgs.nixlore.dev> <423924.patch.6ee60ec750bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423924#discussion_r2199357025
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stackprinter/default.nix b/pkgs/development/python-modules/stackprinter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = version;
> +    hash = "sha256-Offow68i2Nh65sh5ZowlSdV1SKF2RIfwlRv4z1bCu+k=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +

add pytestCheckHook and pythonImportsCheck
