From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yodl: 4.03.03 -> 4.05.00
Date: Thu, 05 Jun 2025 04:36:42 +0000
Message-ID: <414128.rc2127929278@nixpkgs.nixlore.dev>
In-Reply-To: <414128.patch.b87b889cb37b@nixpkgs.nixlore.dev>
References: <414128@nixpkgs.nixlore.dev> <414128.patch.b87b889cb37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414128#discussion_r2127929278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yodl/package.nix b/pkgs/by-name/yo/yodl/package.nix
> @@ -5,55 +5,76 @@
> [...]
>      ./build install macros
> -    ./build install man
> +
> +    runHook postInstall
>    '';
> 
> -  meta = with lib; {
> +  meta = {

```suggestion
  meta = {
    changelog = "https://gitlab.com/fbb-git/yodl/-/blob/${finalAttrs.src.tag}/yodl/changelog";
```
