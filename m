From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Wed, 16 Jul 2025 14:54:34 +0000
Message-ID: <422670.rc2210670469@nixpkgs.nixlore.dev>
In-Reply-To: <422670.rc2210666047@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.rc2210666047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2210670469
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
> @@ -1,40 +1,64 @@
> [...]
> +    in
> +    ''
> +      installShellCompletion --cmd gibo \
> +        --bash <(${emulator} $out/bin/gibo completion bash) \
> +        --fish <(${emulator} $out/bin/gibo completion fish) \
> +        --zsh <(${emulator} $out/bin/gibo completion zsh)
> +    ''
> +  );

just wanted to make sure you understand why this is a thing
