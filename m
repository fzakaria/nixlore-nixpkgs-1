From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecov-cli: init at 9.1.1
Date: Fri, 06 Dec 2024 06:05:48 +0000
Message-ID: <358490.rc1872652215@nixpkgs.nixlore.dev>
In-Reply-To: <358490.patch.1182f0c3e2d9@nixpkgs.nixlore.dev>
References: <358490@nixpkgs.nixlore.dev> <358490.patch.1182f0c3e2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358490#discussion_r1872652215
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/test-results-parser/default.nix b/pkgs/development/python-modules/test-results-parser/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-dhreAWm/Hses/N3XocYX7IZru9nYJqDrmTnJPkKaOwY=";
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +

Could you enable tests with `pytestCheckHook` and `pythonImportsCheck`?
