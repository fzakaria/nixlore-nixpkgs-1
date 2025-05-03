From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwx: 2.1.5 -> 3.0.1
Date: Sat, 03 May 2025 14:04:23 +0000
Message-ID: <403767.rc2072401990@nixpkgs.nixlore.dev>
In-Reply-To: <403767.patch.a796679769a8@nixpkgs.nixlore.dev>
References: <403767@nixpkgs.nixlore.dev> <403767.patch.a796679769a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403767#discussion_r2072401990
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwx/package.nix b/pkgs/by-name/jw/jwx/package.nix
> @@ -4,29 +4,29 @@
> [...]
> -  sourceRoot = "${src.name}/cmd/jwx";
> +  sourceRoot = "${finalAttrs.src.name}/cmd/jwx";
>  
> -  meta = with lib; {
> +  meta = {
>      description = " Implementation of various JWx (Javascript Object Signing and Encryption/JOSE) technologies";
>      mainProgram = "jwx";
>      homepage = "https://github.com/lestrrat-go/jwx";

```suggestion
    homepage = "https://github.com/lestrrat-go/jwx";
    changelog = "https://github.com/lestrrat-go/jwx/blob/v${version}/Changes";
```
