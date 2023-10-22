From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-config: 2023-07-31 -> 2023-09-19
Date: Sun, 22 Oct 2023 11:11:34 +0000
Message-ID: <262682.rc1367885303@nixpkgs.nixlore.dev>
In-Reply-To: <262682.patch.afb8595e105f@nixpkgs.nixlore.dev>
References: <262682@nixpkgs.nixlore.dev> <262682.patch.afb8595e105f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262682#discussion_r1367885303
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-config/default.nix b/pkgs/development/libraries/gnu-config/default.nix
> @@ -6,22 +6,22 @@
> [...]
>      url = "https://git.savannah.gnu.org/cgit/config.git/plain/config.sub?id=${rev}";
> -    sha256 = "0148p54gw10p6sk2rn3gi9vvqm89rk8kcvl9335ckayhanx31381";
> +    hash = "sha256-Rlxf5nx9NrcugIgScWRF1NONS5RzTKjTaoY50SMjh4s=";
>    };
>  in stdenv.mkDerivation {
>    pname = "gnu-config";
> -  version = "2023-07-31";
> +  version = "2023-09-14";

version number should be 2023-09-19 https://git.savannah.gnu.org/cgit/config.git/commit/?id=28ea239c53a2d5d8800c472bc2452eaa16e37af2

```suggestion
  version = "2023-09-19";
```
