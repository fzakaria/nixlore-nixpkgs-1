From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Sun, 28 Jul 2024 12:09:36 +0000
Message-ID: <329939.rc1694233327@nixpkgs.nixlore.dev>
In-Reply-To: <329939.patch.9443df541aa7@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.patch.9443df541aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1694233327
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -41,6 +41,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        ''}
>  
>        ln -s "$out/bin/vcpkg" "$out/share/vcpkg/vcpkg"
> +
> +      # Here's the code that Creates this json file in visual studio deployment and the code that reads it:

Visual Studio is a proper noun so it should be capitalized:
```suggestion
      # Here's the code that Creates this json file in Visual Studio deployment and the code that reads it:
```
