From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Tue, 09 Sep 2025 10:04:11 +0000
Message-ID: <421686.rc2332872797@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2332872797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/update.sh b/pkgs/by-name/ty/typst-full/update.sh
> @@ -0,0 +1,33 @@
> [...]
> +    nix-instantiate --eval -E "with import ./. {}; typst-full.version or (lib.getVersion typst-full)" \
> +        | tr -d '"'
> +)
> +
> +packageMeta="pkgs/by-name/ty/typst/typst-packages-from-universe.toml"
> +packageNix="pkgs/by-name/ty/typst-full/package.nix"
> +
> +maintainers/scripts/update-typst-packages.py --output $packageMeta > /dev/null || exit 1

```suggestion
maintainers/scripts/update-typst-packages.py --output $packageMeta > /dev/null
```
