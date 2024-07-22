From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Mon, 22 Jul 2024 11:27:37 +0000
Message-ID: <328713.rc1686397302@nixpkgs.nixlore.dev>
In-Reply-To: <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.patch.fe58e8856f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1686397302
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -159,12 +169,63 @@ in
> [...]
> +          # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
> +          "char-nvidiactl"
> +          "char-nvidia-caps"
> +          "char-nvidia-uvm"
> +          # ROCm
> +          "char-drm"
> +          "char-kfd"
> +        ];

This reads a lot nicer too, will test it out on my GPU.
