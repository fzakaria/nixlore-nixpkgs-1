From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Sun, 16 Feb 2025 21:56:22 +0000
Message-ID: <357554.rc1957423568@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.389800381191@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.389800381191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r1957423568
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brei/package.nix b/pkgs/by-name/br/brei/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "brei";
> +    rev = "v${version}";
> +    sha256 = "sha256-UbxCgouK+qiELmsiUZDNO6untyzxM8mOVocvhN8g4+Q=";
> +  };
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = [ python3Packages.poetry-core ];

probably should just be build-system now
