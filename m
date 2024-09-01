From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Sun, 01 Sep 2024 02:07:27 +0000
Message-ID: <338610.rc1739953132@nixpkgs.nixlore.dev>
In-Reply-To: <338610.patch.1f9c0c6655af@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.patch.1f9c0c6655af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1739953132
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      This is accomplished through in-process lua API detouring and an easy to use (and distribute) patch system.
> +    '';
> +    # See https://github.com/ethangreen-dev/lovely-injector/issues/72
> +    license = licenses.unfree;
> +    homepage = "https://github.com/ethangreen-dev/lovely-injector";
> +    downloadPage = "https://github.com/ethangreen-dev/lovely-injector/releases";
> +    maintainers = [ maintainers.antipatico ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    license = lib.licenses.unfree;
    homepage = "https://github.com/ethangreen-dev/lovely-injector";
    downloadPage = "https://github.com/ethangreen-dev/lovely-injector/releases";
    maintainers = [ lib.maintainers.antipatico ];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
