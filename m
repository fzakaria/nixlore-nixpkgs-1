From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ameba-ls: init at 0.1.0
Date: Mon, 09 Jun 2025 14:56:23 +0000
Message-ID: <413869.rc2135883335@nixpkgs.nixlore.dev>
In-Reply-To: <413869.patch.82ad9c579791@nixpkgs.nixlore.dev>
References: <413869@nixpkgs.nixlore.dev> <413869.patch.82ad9c579791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413869#discussion_r2135883335
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ameba-ls/package.nix b/pkgs/by-name/am/ameba-ls/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  # There are no actual tests
> +  doCheck = false;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    install -Dm555 bin/ameba-ls "$out/bin/"

```suggestion
    install -Dm555 bin/ameba-ls -t "$out/bin/"
```
