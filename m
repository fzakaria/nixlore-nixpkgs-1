From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Sat, 13 Jul 2024 00:21:46 +0000
Message-ID: <326672.rc1676573748@nixpkgs.nixlore.dev>
In-Reply-To: <326672@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1676573748
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feather-format/default.nix b/pkgs/development/python-modules/feather-format/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dependencies = [ pyarrow ];
> +
> +  pythonImportsCheck = [ "feather" ];
> +
> +  meta = {
> +    description = "Simple wrapper library to the Apache Arrow-based Feather File Format";
> +    homepage = "https://github.com/wesm/feather";
> +    license = lib.licenses.apsl20;

```suggestion
    license = lib.licenses.asl20;
```
`apsl20` is deprecated.
https://github.com/NixOS/nixpkgs/blob/f9d80213984daaf1a375f4199b4f666ce5bd21d3/lib/licenses.nix#L1321-L1326
