From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sat, 06 Apr 2024 10:01:33 +0000
Message-ID: <297426.rc1554560186@nixpkgs.nixlore.dev>
In-Reply-To: <297426.patch.21ec21e58165@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.patch.21ec21e58165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1554560186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "Language Server for Luau";
> +    homepage = "https://github.com/JohnnyMorganz/luau-lsp";
> +    downloadPage = "https://github.com/JohnnyMorganz/luau-lsp/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    badPlatforms = lib.platforms.darwin;

```suggestion
```
You don't need badPlatforms when platforms doesn't include darwin
