From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.yanc: drop
Date: Sat, 27 Jul 2024 02:22:47 +0000
Message-ID: <329978.rc1693728910@nixpkgs.nixlore.dev>
In-Reply-To: <329978.patch.bd081b709bdb@nixpkgs.nixlore.dev>
References: <329978@nixpkgs.nixlore.dev> <329978.patch.bd081b709bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329978#discussion_r1693728910
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -613,6 +613,7 @@ mapAliases ({
>    xenomapper = throw "xenomapper was moved to pkgs.xenomapper"; # added 2021-12-31
>    XlsxWriter = xlsxwriter; # added 2023-02-19
>    Yapsy = yapsy; # added 2023-02-19
> +  yanc  = throw "yanc has been removed because it rely on nose"; # added 2024-07-27

```suggestion
  yanc  = throw "yanc has been removed because it relies on nose"; # added 2024-07-27
```
nit
