From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: drop
Date: Fri, 12 Jan 2024 09:24:53 +0000
Message-ID: <279997.rc1450118882@nixpkgs.nixlore.dev>
In-Reply-To: <279997.patch.d1c42ac35002@nixpkgs.nixlore.dev>
References: <279997@nixpkgs.nixlore.dev> <279997.patch.d1c42ac35002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279997#discussion_r1450118882
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -734,6 +734,7 @@ mapAliases ({
>    openmpt123 = libopenmpt; # Added 2021-09-05
>    openssl_3_0 = openssl_3; # Added 2022-06-27
>    openvpn_24 = throw "openvpn_24 has been removed, because it went EOL. 2.5.x or newer is still available"; # Added 2023-01-23
> +  optparse-bash = throw "'optparse-bash' (GitHub: nk412/optparse) has been revoved. Use 'argparse' instead"; # Added 2024-01-12

```suggestion
  optparse-bash = throw "'optparse-bash' (GitHub: nk412/optparse) has been removed. Use 'argparse' instead"; # Added 2024-01-12
```

Typo (?)
