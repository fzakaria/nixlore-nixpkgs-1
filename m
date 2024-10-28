From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Mon, 28 Oct 2024 20:39:36 +0000
Message-ID: <335846.rc1819730671@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1819730671
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    installManPage doc/man/autotier.8.gz
> +
> +    # Completions
> +    mkdir -p $out/share/bash-completion/completions
> +    cp doc/completion/*.bash-completion $out/share/bash-completion/completions/
> +
> +    # Scripts
> +    install -Dm755 -t  $out/bin/ script/autotier-init-dirs

nit
```suggestion
    install -Dm755 -t $out/bin/ script/autotier-init-dirs
```
