From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: unstable-2023-08-03 -> 0-unstable-2024-04-13
Date: Sat, 13 Apr 2024 11:12:24 +0000
Message-ID: <303813.rc1563960159@nixpkgs.nixlore.dev>
In-Reply-To: <303813.patch.0e9632b597df@nixpkgs.nixlore.dev>
References: <303813@nixpkgs.nixlore.dev> <303813.patch.0e9632b597df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303813#discussion_r1563960159
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/generic.nix b/pkgs/games/fteqw/generic.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation {
>    inherit pname buildFlags buildInputs nativeBuildInputs postFixup;
> -  version = "unstable-2023-08-03";
> +  version = "unstable-2024-04-13";

```suggestion
  version = "0-unstable-2024-04-13";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
