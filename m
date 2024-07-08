From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.ponyc: mark broken for musl
Date: Mon, 08 Jul 2024 09:09:07 +0000
Message-ID: <281641.rc1668276633@nixpkgs.nixlore.dev>
In-Reply-To: <281641.patch.fd27cf3c9a31@nixpkgs.nixlore.dev>
References: <281641@nixpkgs.nixlore.dev> <281641.patch.fd27cf3c9a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281641#discussion_r1668276633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -111,5 +111,9 @@ stdenv.mkDerivation (rec {
>      license = licenses.bsd2;
>      maintainers = with maintainers; [ kamilchm patternspandemic redvers ];
>      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
> +    # Broken for Musl at 2024-01-17. Tracking issue:
> +    # https://github.com/NixOS/nixpkgs/issues/281592
> +    # Error: pop_var_context: head of shell_variables not a function context

```suggestion
```
that is just a follow up error in bash and happens often when the build fails.
