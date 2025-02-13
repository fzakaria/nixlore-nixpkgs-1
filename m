From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Thu, 13 Feb 2025 14:11:00 +0000
Message-ID: <381375.rc1954573466@nixpkgs.nixlore.dev>
In-Reply-To: <381375.patch.cc93e4f438d0@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.patch.cc93e4f438d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r1954573466
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -331,7 +331,7 @@ mapAliases {
>    dtv-scan-tables_linuxtv = dtv-scan-tables; # Added 2023-03-03
>    dtv-scan-tables_tvheadend = dtv-scan-tables; # Added 2023-03-03
>    du-dust = dust; # Added 2024-01-19
> -  dwfv = throw "'dwfv' has been removed due to lack of upstream maintenance";
> +  dump1090 = dump1090-fa; # Added 2024-02-12

```suggestion
  dump1090 = dump1090-fa; # Added 2024-02-12
  dwfv = throw "'dwfv' has been removed due to lack of upstream maintenance";
```

There's no reason to delete the other alias
