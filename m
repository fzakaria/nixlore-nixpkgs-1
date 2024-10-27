From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipe:7.2.27 -> 7.2.30
Date: Sun, 27 Oct 2024 14:17:59 +0000
Message-ID: <351533.rc1818110009@nixpkgs.nixlore.dev>
In-Reply-To: <351533.patch.f2cee7be5ce1@nixpkgs.nixlore.dev>
References: <351533@nixpkgs.nixlore.dev> <351533.patch.f2cee7be5ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351533#discussion_r1818110009
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
> @@ -23,11 +23,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ipe";
> -  version = "7.2.27";
> +  version = "7.2.30";
>  
>    src = fetchurl {

```suggestion
  src = fetchFromGitHub {
    owner = "otfried";
    repo = "ipe";
    rev = "refs/tags/v${version}";
    hash = "";
  };
```

refetch the hash.
