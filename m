From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: init at 0.1.9-unstable-2024-06-28
Date: Sun, 03 Nov 2024 21:18:04 +0000
Message-ID: <351860.rc1827068319@nixpkgs.nixlore.dev>
In-Reply-To: <351860.rc1820044760@nixpkgs.nixlore.dev>
References: <351860@nixpkgs.nixlore.dev> <351860.rc1820044760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351860#discussion_r1827068319
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    installShellCompletion --cmd earbuds \
> +      --bash <($out/bin/earbuds --generate bash) \
> +      --fish <($out/bin/earbuds --generate fish) \
> +      --zsh <($out/bin/earbuds --generate zsh)
> +  '';
> +
> +  meta = {
> +    description = "A free CLI tool to control your Galaxy Buds";

For reference: https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
