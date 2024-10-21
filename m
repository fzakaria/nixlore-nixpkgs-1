From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvmm: init at 0-unstable-2024-10-19
Date: Mon, 21 Oct 2024 07:51:26 +0000
Message-ID: <350104.rc1808274436@nixpkgs.nixlore.dev>
In-Reply-To: <350104.patch.c6b1e1cf52bb@nixpkgs.nixlore.dev>
References: <350104@nixpkgs.nixlore.dev> <350104.patch.c6b1e1cf52bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350104#discussion_r1808274436
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvmm/package.nix b/pkgs/by-name/op/openvmm/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      "bitvec-1.1.0" = "sha256-uXOTbrGCSnl/F6IJPZuViZKXg4BEMG4+lVcLxK5KIwc=";
> +      "ms-tpm-20-ref-0.1.0" = "sha256-eB3MWRlOPtxG55sLH7HIWzSjVEY05IIBZOltTpsGpnE=";
> +      "mshv-bindings-0.1.1" = "sha256-CZEhFb9qDR260OFA/mlTldEMFlF8bhawVAxXFWqPIcU=";
> +      "pbjson-build-0.5.1" = "sha256-itmY3c35O7j0Otb1qyr2IDUw1MBWOCB3WwyU60ajBO4=";
> +    };
> +  };
> +
> +  separateDebugInfo = true;

Usually IME this goes after src, but if you like it here then I don't mind :)
