From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Sat, 04 Jan 2025 00:32:27 +0000
Message-ID: <335846.rc1902251310@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1902251310
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    installManPage doc/man/autotier.8
> +
> +    # Completions
> +    installShellCompletion --bash doc/completion/autotier.bash-completion
> +    installShellCompletion --bash doc/completion/autotierfs.bash-completion
> +
> +    # Scripts
> +    install -Dm755 -t $out/bin/ script/autotier-init-dirs

```suggestion
    installBin script/autotier-init-dirs
```
