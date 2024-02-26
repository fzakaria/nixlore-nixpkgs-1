From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Mon, 26 Feb 2024 22:30:37 +0000
Message-ID: <289513.rc1503395196@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1503395196
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -15,124 +15,134 @@
> [...]
> +    ]
> +    ++ optionals metalSupport [ MetalKit ];
> +
> +   cudaBuildInputs = with cudaPackages; [
> +    cuda_cccl.dev # <nv/target>
> +
> +    # A temporary hack for reducing the closure size, remove once cudaPackages
> +    # have stopped using lndir: https://github.com/NixOS/nixpkgs/issues/271792

It's on the [Roadmap 🔮](https://github.com/NixOS/nixpkgs/issues/271792#event-de0a2e54-18e7-508c-84de-8f1c4528ea34)!
