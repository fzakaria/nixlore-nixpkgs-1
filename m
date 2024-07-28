From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/ca: add support for hashed certificates
Date: Sun, 28 Jul 2024 20:12:32 +0000
Message-ID: <303265.rc1694316886@nixpkgs.nixlore.dev>
In-Reply-To: <303265.patch.8088c78fba4d@nixpkgs.nixlore.dev>
References: <303265@nixpkgs.nixlore.dev> <303265.patch.8088c78fba4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303265#discussion_r1694316886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -201,6 +201,9 @@ in {
>  
>      hardware.steam-hardware.enable = true;
>  
> +    # Some games require hashed certificates

```suggestion
    # Some games (eg. Drawful 2, Jackbox Party Pack 2, Crusader Kings 3) require hashed certificates
```
