From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Mon, 26 Feb 2024 22:33:30 +0000
Message-ID: <289513.rc1503397596@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1503397596
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -15,124 +15,134 @@
> [...]
> -    hash = "sha256-ikJUToUbA60u/8azR6dPmPyodq/nQe5L2aotlYBclaE=";
> +    hash = "sha256-Gu7E6yWkxIjqENzSE+UtuQmUKEPgC/5WzZCekduB36E=";
>    };
> 
>    postPatch = ''
>      substituteInPlace ./ggml-metal.m \
>        --replace '[bundle pathForResource:@"ggml-metal" ofType:@"metal"];' "@\"$out/bin/ggml-metal.metal\";"
>    '';

Unrelated to your change: this is such an odd line and I wonder why the Nix build needs it. I'm no Metal-head, though.
