From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Fri, 21 Mar 2025 08:29:04 +0000
Message-ID: <391729.rc2007079277@nixpkgs.nixlore.dev>
In-Reply-To: <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2007079277
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    kdePackages.poppler
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "WITH_BOOTSTRAPPING" true)
> +    (lib.cmakeBool "USE_SYSTEM_POPPLER" true)
> +    (lib.cmakeBool "USE_SYSTEM_POPPLER_QT" true)
> +    # Miktex infer install prefix by stripping CMAKE_INSTALL_BINDIR from the called program.

```suggestion
    # Miktex infers install prefix by stripping CMAKE_INSTALL_BINDIR from the called program.
```
