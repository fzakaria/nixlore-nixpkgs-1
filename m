From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yubikey-manager-qt: fix build
Date: Mon, 15 Jan 2024 09:26:17 +0000
Message-ID: <280995.rc1452116822@nixpkgs.nixlore.dev>
In-Reply-To: <280995.patch.87bcbed6931e@nixpkgs.nixlore.dev>
References: <280995@nixpkgs.nixlore.dev> <280995.patch.87bcbed6931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280995#discussion_r1452116822
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1121,6 +1121,7 @@ mapAliases ({
>    yacc = bison; # moved from top-level 2021-03-14
>    yafaray-core = libyafaray; # Added 2022-09-23
>    yarn2nix-moretea-openssl_1_1 = throw "'yarn2nix-moretea-openssl_1_1' has been removed."; # Added 2023-02-04
> +  yubikey-manager4 = throw "yubikey-manager4 has been removed as yubikey-manager-qt updated to yubikey-manager(5). Please try to update, too."; # Added 2024-01-14

```suggestion
  yubikey-manager4 = throw "yubikey-manager4 has been removed, since it is no longer supported by yubikey-manager-qt. Please update to yubikey-manager."; # Added 2024-01-14
```

It's preferrable to not reference new versions, it can confuse people.
