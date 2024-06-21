From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.3 -> 26.1.9
Date: Fri, 21 Jun 2024 21:51:21 +0000
Message-ID: <320861.rc1649457827@nixpkgs.nixlore.dev>
In-Reply-To: <320861.patch.65319e291ba6@nixpkgs.nixlore.dev>
References: <320861@nixpkgs.nixlore.dev> <320861.patch.65319e291ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320861#discussion_r1649457827
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -141,6 +141,7 @@ mapAliases ({
>    bro = throw "'bro' has been renamed to/replaced by 'zeek'"; # Converted to throw 2023-09-10
>    inherit (libsForQt5.mauiPackages) buho; # added 2022-05-17
>    bukut = throw "bukut has been removed since it has been archived by upstream"; # Added 2023-05-24
> +  butler = "butler was removed because it was broken and abandoned upstream"; # added 2024-06-18

```suggestion
  butler = throw "butler was removed because it was broken and abandoned upstream"; # added 2024-06-18
```
