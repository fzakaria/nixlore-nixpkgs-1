From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rush: add maintainer and fix warning
Date: Thu, 27 Mar 2025 10:28:54 +0000
Message-ID: <393406.rc2016182061@nixpkgs.nixlore.dev>
In-Reply-To: <393406.patch.14434a98430d@nixpkgs.nixlore.dev>
References: <393406@nixpkgs.nixlore.dev> <393406.patch.14434a98430d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393406#discussion_r2016182061
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rush/package.nix b/pkgs/by-name/ru/rush/package.nix
> @@ -25,7 +25,8 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> -  meta = {
> +  meta = with lib; {
> +    mainProgram = pname;

```suggestion
    mainProgram = "rush";
```
