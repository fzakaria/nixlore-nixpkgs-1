From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Tue, 18 Jun 2024 14:00:39 +0000
Message-ID: <319786.rc1644522636@nixpkgs.nixlore.dev>
In-Reply-To: <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1644522636
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +    + ''
> +      runHook postCheck
> +    '';
> +
> +  meta = with lib; {
> +    description = ''
> +      Python package built to ease deep learning on graph, on top of existing DL frameworks.
> +    '';

```suggestion
    description = "Python package built to ease deep learning on graph, on top of existing DL frameworks";
```
Please remove the trailing period.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
