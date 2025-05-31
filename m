From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfsort: init at 0.6.0
Date: Sat, 31 May 2025 18:58:25 +0000
Message-ID: <412669.rc2118169040@nixpkgs.nixlore.dev>
In-Reply-To: <412669.patch.cff003172b57@nixpkgs.nixlore.dev>
References: <412669@nixpkgs.nixlore.dev> <412669.patch.cff003172b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412669#discussion_r2118169040
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "Utility to sort Terraform variables, outputs, locals and terraform blocks";
> +    homepage = "https://github.com/AlexNabokikh/tfsort";
> +    license = lib.licenses.asl20;
> +    mainProgram = "tfsort";
> +    maintainers = [
> +      lib.maintainers.alexnabokikh
> +    ];
> +    platforms = lib.platforms.all;

```suggestion
```
This is actually not needed, [as it is set by default](https://github.com/NixOS/nixpkgs/blob/d55cd23219f5482f507bf172f24651c15e42a23a/pkgs/build-support/go/module.nix#L401)
