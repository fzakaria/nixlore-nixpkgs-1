From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Sun, 02 Mar 2025 09:43:31 +0000
Message-ID: <381375.rc1976584248@nixpkgs.nixlore.dev>
In-Reply-To: <381375.rc1976382544@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.rc1976382544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r1976584248
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -332,6 +332,7 @@ mapAliases {
>    dtv-scan-tables_tvheadend = dtv-scan-tables; # Added 2023-03-03
>    du-dust = dust; # Added 2024-01-19
>    dump1090 = dump1090-fa; # Added 2024-02-12
> +  dwfv = throw "'dwfv' has been removed due to lack of upstream maintenance";

My bad! Thanks for noticing, just fixed it
