From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbake: init at 1.2.4
Date: Sat, 28 Jun 2025 02:37:23 +0000
Message-ID: <419994.rc2173092582@nixpkgs.nixlore.dev>
In-Reply-To: <419994.patch.ea5176f00894@nixpkgs.nixlore.dev>
References: <419994@nixpkgs.nixlore.dev> <419994.patch.ea5176f00894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419994#discussion_r2173092582
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  pythonImportsCheck = [ "bake" ];
> +
> +  meta = {
> +    description = "Makefile formatter and linter";
> +    homepage = "https://github.com/EbodShojaei/bake";
> +    changelog = "https://github.com/EbodShojaei/bake/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/EbodShojaei/bake/blob/${src.tag}/CHANGELOG.md";
```
