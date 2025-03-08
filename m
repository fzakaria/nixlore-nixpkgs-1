From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: enable flakes when using nixos-generate-config --flake
Date: Sat, 08 Mar 2025 17:59:37 +0000
Message-ID: <387594.rc1986125824@nixpkgs.nixlore.dev>
In-Reply-To: <387594.patch.b32b014fd920@nixpkgs.nixlore.dev>
References: <387594@nixpkgs.nixlore.dev> <387594.patch.b32b014fd920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387594#discussion_r1986125824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -86,6 +86,8 @@ let
>            ./hardware-configuration.nix
>          ];
>  
> +    $nixConfig
> +

```suggestion
```
