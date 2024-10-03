From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.augeas: init at 0.6
Date: Thu, 03 Oct 2024 04:53:48 +0000
Message-ID: <345943.rc1785628627@nixpkgs.nixlore.dev>
In-Reply-To: <345943.patch.964d4d949523@nixpkgs.nixlore.dev>
References: <345943@nixpkgs.nixlore.dev> <345943.patch.964d4d949523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345943#discussion_r1785628627
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -56,6 +56,8 @@ let
>  
>      atdgen-runtime = callPackage ../development/ocaml-modules/atdgen/runtime.nix { };
>  
> +    augeas = callPackage ../development/ocaml-modules/augeas { };

```suggestion
    augeas = callPackage ../development/ocaml-modules/augeas {
      inherit (pkgs) augeas;
    };
```
