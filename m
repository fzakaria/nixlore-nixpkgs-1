From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Tue, 18 Feb 2025 04:42:55 +0000
Message-ID: <382630.rc1959050634@nixpkgs.nixlore.dev>
In-Reply-To: <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1959050634
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/age-plugin-tpm-decrypt.nix b/nixos/tests/age-plugin-tpm-decrypt.nix
> @@ -0,0 +1,33 @@
> [...]
> +          age
> +          age-plugin-tpm
> +        ];
> +      };
> +
> +    testScript = ''
> +      machine.start()
> +      machine.wait_for_unit("multi-user.target")

Do we need that?
