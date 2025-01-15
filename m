From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: fix minor typo
Date: Wed, 15 Jan 2025 20:19:54 +0000
Message-ID: <374130.rc1917283824@nixpkgs.nixlore.dev>
In-Reply-To: <374130.patch.fc43d7524544@nixpkgs.nixlore.dev>
References: <374130@nixpkgs.nixlore.dev> <374130.patch.fc43d7524544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374130#discussion_r1917283824
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -90,7 +90,7 @@ let
>        You have set specialArgs.pkgs, which means that options like nixpkgs.config
>        and nixpkgs.overlays will be ignored. If you wish to reuse an already created
>        pkgs, which you know is configured correctly for this NixOS configuration,
> -      please import the `nixosModules.pkgsReadOnly` module from the nixpkgs flake or
> +      please import the `nixosModules.readOnlyPkg` module from the nixpkgs flake or

```suggestion
      please import the `nixosModules.readOnlyPkgs` module from the nixpkgs flake or
```

I, uh, think it might still be typo'd 😅
