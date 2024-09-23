From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Mon, 23 Sep 2024 04:46:00 +0000
Message-ID: <343101.rc1770766855@nixpkgs.nixlore.dev>
In-Reply-To: <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1770766855
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/earcut/default.nix b/pkgs/development/python-modules/earcut/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dependencies = [
> +    numpy
> +  ];
> +
> +  pythonImportsCheck = [ "earcut" ];
> +
> +  meta = {
> +    description = "A pure Python port of the earcut JS triangulation library";

```suggestion
    description = "Pure Python port of the earcut JS triangulation library";
```
> Not start with definite (“The”) or indefinite (“A”/“An”) article.

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
