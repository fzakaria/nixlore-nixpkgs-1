From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: replace name with pname
Date: Sat, 15 Jun 2024 07:44:39 +0000
Message-ID: <315183.rc1640863883@nixpkgs.nixlore.dev>
In-Reply-To: <315183.patch.079224fff995@nixpkgs.nixlore.dev>
References: <315183@nixpkgs.nixlore.dev> <315183.patch.079224fff995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315183#discussion_r1640863883
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgourou/default.nix b/pkgs/development/libraries/libgourou/default.nix
> @@ -10,11 +10,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "libgourou";
> +  pname = "libgourou";
>    version = "0.8.2";
>  
>    src = fetchzip {
> -    url = "https://indefero.soutade.fr/p/${name}/source/download/v${version}/";
> +    url = "https://indefero.soutade.fr/p/${pname}/source/download/v${version}/";

```suggestion
    url = "https://indefero.soutade.fr/p/libgourou/source/download/v${version}/";
```
