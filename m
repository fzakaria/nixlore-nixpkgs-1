From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Fri, 22 Mar 2024 11:27:59 +0000
Message-ID: <297642.rc1535432336@nixpkgs.nixlore.dev>
In-Reply-To: <297642@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#discussion_r1535432336
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
> @@ -43,14 +43,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    installShellCompletion --cmd nimbo \
> -      --zsh <(_NIMBO_COMPLETE=source_zsh $out/bin/nimbo) \
> -      --bash <(_NIMBO_COMPLETE=source_bash $out/bin/nimbo) \
> -      --fish  <(_NIMBO_COMPLETE=source_fish $out/bin/nimbo)
> +    installShellCompletion --cmd tenv \
> +      --zsh <($out/bin/tenv completion zsh) \
> +      --bash <($out/bin/tenv completion bash) \
> +      --fish <($out/bin/tenv completion fish)

Isn't `nimbo` the wrong file?
