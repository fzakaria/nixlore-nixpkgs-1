From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Fri, 05 Jul 2024 15:55:37 +0000
Message-ID: <318525.rc1666957707@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1666957707
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -216,6 +216,7 @@ mapAliases ({
>    crispyDoom = crispy-doom; # Added 2023-05-01
>    cryptowatch-desktop = throw "Cryptowatch Desktop was sunset on September 30th 2023 and has been removed from nixpkgs"; # Added 2023-12-22
>    clash = throw "'clash' has been removed, upstream gone. Consider using 'mihomo' instead."; # added 2023-11-10
> +  clash-verge = throw "'clash-verge' has been renamed removed, as it was broken and unmaintained. Consider using 'clash-verge-rev' or 'clash-nyanpasu' instead"; # Added 2024-07-04

```suggestion
  clash-verge = throw "'clash-verge' has been removed, as it was broken and unmaintained. Consider using 'clash-verge-rev' or 'clash-nyanpasu' instead"; # Added 2024-07-04
```
