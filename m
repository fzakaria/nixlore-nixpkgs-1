From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 00:06:52 +0000
Message-ID: <414083.rc2127659003@nixpkgs.nixlore.dev>
In-Reply-To: <414083.patch.22b88ba79d8f@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev> <414083.patch.22b88ba79d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#discussion_r2127659003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/culvert/package.nix b/pkgs/by-name/cu/culvert/package.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation {
>  
>    meta = with lib; {
>      homepage = "https://github.com/amboar/culvert";
> -    description = "A Test and Debug Tool for BMC AHB Interfaces ";
> +    description = "Test and Debug Tool for BMC AHB Interfaces ";

```suggestion
    description = "Test and Debug Tool for BMC AHB Interfaces";
```
