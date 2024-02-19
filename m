From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Mon, 19 Feb 2024 11:14:32 +0000
Message-ID: <287864.rc1494393368@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1494393368
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5526,6 +5526,8 @@ self: super: with self; {
>  
>    impacket = callPackage ../development/python-modules/impacket { };
>  
> +  import-expression = callPackage ../development/python-modules/import-expression {};

```suggestion
  import-expression = callPackage ../development/python-modules/import-expression { };
```
