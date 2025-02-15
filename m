From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-enum34: remove
Date: Sat, 15 Feb 2025 00:26:16 +0000
Message-ID: <382168.rc1956946508@nixpkgs.nixlore.dev>
In-Reply-To: <382168.patch.e2ea971c1364@nixpkgs.nixlore.dev>
References: <382168@nixpkgs.nixlore.dev> <382168.patch.e2ea971c1364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382168#discussion_r1956946508
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -719,6 +719,7 @@ mapAliases ({
>    twitter-common-log = throw "twitter-common-log has been removed because it is abandoned and unmaintained"; # added 2024-07-14
>    twitter-common-options = throw "twitter-common-options has been removed because it is abandoned and unmaintained"; # added 2024-07-14
>    types-cryptography = throw "types-cryptography has been removed because it is obsolete since cryptography version 3.4.4."; # added 2022-05-30
> +  types-enum34 = throw "types-enum34 is obselete since Python 3.4";

```suggestion
  types-enum34 = throw "types-enum34 is obselete since Python 3.4"; # added 2025-02-15
```
besides this lgtm
