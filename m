From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.copykitten: init at 1.2.3
Date: Sun, 05 Jan 2025 03:24:26 +0000
Message-ID: <368748.rc1903188939@nixpkgs.nixlore.dev>
In-Reply-To: <368748.patch.834d612e355a@nixpkgs.nixlore.dev>
References: <368748@nixpkgs.nixlore.dev> <368748.patch.834d612e355a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368748#discussion_r1903188939
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/copykitten/default.nix b/pkgs/development/python-modules/copykitten/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    hash = "sha256-Qgg2S1nRwWs2O81huj1g4wq7v4G377T+V8/1rjhz1ZE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pillow
> +  ];

This probably should go within `dependencies`, can you also move it below `build-system`?
