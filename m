From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.phylophlan: init at 3.1.1
Date: Sun, 22 Sep 2024 16:32:39 +0000
Message-ID: <343699.rc1770590170@nixpkgs.nixlore.dev>
In-Reply-To: <343699.patch.76ac25aa9680@nixpkgs.nixlore.dev>
References: <343699@nixpkgs.nixlore.dev> <343699.patch.76ac25aa9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343699#discussion_r1770590170
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phylophlan/package.nix b/pkgs/by-name/ph/phylophlan/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      # Not revelant in this context
> +      rm -f $out/bin/phylophlan_write_default_configs.sh
> +    '';
> +
> +    meta = {
> +      homepage = "https://github.com/biobakery/phylophlan";
> +      description = "Precise phylogenetic analysis of microbial isolates and genomes from metagenomes";
> +      changelog = "https://github.com/biobakery/phylophlan/releases/tag/${finalAttrs.version}";

Please consider


```suggestion
      changelog = "https://github.com/biobakery/phylophlan/releases";
```
https://github.com/NixOS/nixpkgs/issues/336454
