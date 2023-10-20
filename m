From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 7.0.3 -> 7.1
Date: Fri, 20 Oct 2023 17:10:12 +0000
Message-ID: <262276.rc1367286436@nixpkgs.nixlore.dev>
In-Reply-To: <262276.patch.d60f2c9bcb0a@nixpkgs.nixlore.dev>
References: <262276@nixpkgs.nixlore.dev> <262276.patch.d60f2c9bcb0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262276#discussion_r1367286436
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20289,7 +20289,8 @@ with pkgs;
>    texinfo6_5 = callPackage ../development/tools/misc/texinfo/6.5.nix { }; # needed for allegro
>    texinfo6_7 = callPackage ../development/tools/misc/texinfo/6.7.nix { }; # needed for gpm, iksemel and fwknop
>    texinfo6 = callPackage ../development/tools/misc/texinfo/6.8.nix { };
> -  texinfo7 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
> +  texinfo7_0 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
> +  texinfo7 = callPackage ../development/tools/misc/texinfo/7.1.nix { };

Let's be more explicit:

```suggestion
  texinfo7_0 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
  texinfo7_1 = callPackage ../development/tools/misc/texinfo/7.1.nix { };
  texinfo = texinfo7_1;
```
