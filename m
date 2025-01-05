From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sun, 05 Jan 2025 11:20:27 +0000
Message-ID: <331011.rc1903249230@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1903249230
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      llvmPackages = llvmPackages_13;
> +      hash = "sha256-x2c4c9RSrNWGqEngio4ArW7dJjW0gg+8nqBwPcR721k=";
> +    };
> +    "0.10.1" = {
> +      llvmPackages = llvmPackages_15;
> +      hash = "sha256-69QIkkKzApOGfrBdgtmxFMDytRkSh+0YiaJQPbXsBeo=";
> +    };
> +    "0.11" = {

```suggestion
    "0.11.0" = {
```
