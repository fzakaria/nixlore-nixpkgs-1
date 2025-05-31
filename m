From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfsort: init at 0.6.0
Date: Sat, 31 May 2025 16:52:51 +0000
Message-ID: <412669.rc2118057277@nixpkgs.nixlore.dev>
In-Reply-To: <412669.patch.cff003172b57@nixpkgs.nixlore.dev>
References: <412669@nixpkgs.nixlore.dev> <412669.patch.cff003172b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412669#discussion_r2118057277
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    license = lib.licenses.asl20;
> +    mainProgram = "tfsort";
> +    maintainers = [
> +      lib.maintainers.alexnabokikh
> +    ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
