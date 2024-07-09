From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docpars: init 0.3.0
Date: Tue, 09 Jul 2024 03:28:31 +0000
Message-ID: <301129.rc1669621116@nixpkgs.nixlore.dev>
In-Reply-To: <301129.patch.46e19f544461@nixpkgs.nixlore.dev>
References: <301129@nixpkgs.nixlore.dev> <301129.patch.46e19f544461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301129#discussion_r1669621116
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docpars/package.nix b/pkgs/by-name/do/docpars/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-gp1fOSTlDyOZ007jvsq4LgGRumn1946rmWqzU7qEDjo=";
> +  };
> +
> +
> +  cargoHash = "sha256-q/1AL4Q6WIRi1hnWOxmi7w6N7r4hLRUeOifritY24a0=";
> +
> +  meta = with lib; {
> +    description = "An ultra-fast parser for declarative command-line options for your shell scripts";

```suggestion
    description = "Ultra-fast parser for declarative command-line options for your shell scripts";
```
