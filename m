From: "skwig" <skwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens-bin: init at 1.6.1
Date: Sun, 26 Oct 2025 22:09:40 +0000
Message-ID: <407120.rc2464133227@nixpkgs.nixlore.dev>
In-Reply-To: <407120.rc2464115601@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev> <407120.rc2464115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120#discussion_r2464133227
X-GitHub-Login: skwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ skwig ];
> +    platforms = builtins.attrNames sources;
> +  };
> +
> +in
> +if stdenv.hostPlatform.isDarwin then
> +  callPackage ./darwin.nix {

replaced with a `import`
