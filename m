From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Sat, 01 Mar 2025 10:30:07 +0000
Message-ID: <381375.rc1976382544@nixpkgs.nixlore.dev>
In-Reply-To: <381375.patch.cc93e4f438d0@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.patch.cc93e4f438d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r1976382544
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -332,6 +332,7 @@ mapAliases {
>    dtv-scan-tables_tvheadend = dtv-scan-tables; # Added 2023-03-03
>    du-dust = dust; # Added 2024-01-19
>    dump1090 = dump1090-fa; # Added 2024-02-12
> +  dwfv = throw "'dwfv' has been removed due to lack of upstream maintenance";

This is removed in the first commit, added back in the second. Please move the addition back into the first commit.
