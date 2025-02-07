From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sectxt: init at 0.9.6
Date: Fri, 07 Feb 2025 23:17:15 +0000
Message-ID: <378273.rc1947311499@nixpkgs.nixlore.dev>
In-Reply-To: <378273.patch.6fa6f314bb65@nixpkgs.nixlore.dev>
References: <378273@nixpkgs.nixlore.dev> <378273.patch.6fa6f314bb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378273#discussion_r1947311499
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy-dtc/default.nix b/pkgs/development/python-modules/pgpy-dtc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cryptography
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    homepage = "https://github.com/DigitalTrustCenter/PGPy_dtc";
> +    description = "Pretty Good Privacy for Python";

add changelog
