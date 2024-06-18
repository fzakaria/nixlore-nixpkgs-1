From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Tue, 18 Jun 2024 14:01:47 +0000
Message-ID: <319786.rc1644524424@nixpkgs.nixlore.dev>
In-Reply-To: <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1644524424
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +      runHook postCheck
> +    '';
> +
> +  meta = with lib; {
> +    description = ''
> +      Python package built to ease deep learning on graph, on top of existing DL frameworks.
> +    '';
> +    homepage = "https://www.dgl.ai/";

```suggestion
    homepage = "https://www.dgl.ai/";
    changelog = "https://github.com/dmlc/dgl/releases/tag/${src.rev}"
```
Adding `meta.changelog` should be useful for future updates.
