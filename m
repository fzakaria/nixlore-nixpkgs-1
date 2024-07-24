From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janestreet: 0.16 -> 0.17
Date: Wed, 24 Jul 2024 15:23:26 +0000
Message-ID: <329201.rc1690014325@nixpkgs.nixlore.dev>
In-Reply-To: <329201.patch.3623304fceb3@nixpkgs.nixlore.dev>
References: <329201@nixpkgs.nixlore.dev> <329201.patch.3623304fceb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201#discussion_r1690014325
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -751,7 +751,9 @@ let
>  
>      # Jane Street
>      janePackage =
> -      if lib.versionOlder "4.13.1" ocaml.version
> +      if lib.versionOlder "5.0" ocaml.version

```suggestion
      if lib.versionOlder "5.1" ocaml.version
```

To be consistent with the minimum set in `janePackage_0_17.nix`.
