From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redocly-cli: 1.6.0 -> 1.12.0, rename to redocly
Date: Sat, 27 Apr 2024 08:33:44 +0000
Message-ID: <304094.rc1581760646@nixpkgs.nixlore.dev>
In-Reply-To: <304094.patch.390a5cde6ade@nixpkgs.nixlore.dev>
References: <304094@nixpkgs.nixlore.dev> <304094.patch.390a5cde6ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304094#discussion_r1581760646
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
> @@ -32,24 +32,27 @@ buildNpmPackage rec {
> [...]
>      runHook postInstallCheck
>    '';
>  
>    doInstallCheck = true;
>  
>    meta = {
> -    description = "Redocly CLI makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more.";
> +    description = "Redocly CLI makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more";

Don't repeat package name.

```suggestion
    description = "A tool that makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more";
```
