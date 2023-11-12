From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheAnt_1_9: remove
Date: Sun, 12 Nov 2023 08:56:55 +0000
Message-ID: <266987.rc1390365542@nixpkgs.nixlore.dev>
In-Reply-To: <266987.rc1390364690@nixpkgs.nixlore.dev>
References: <266987@nixpkgs.nixlore.dev> <266987.rc1390364690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266987#discussion_r1390365542
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -67,6 +67,7 @@ mapAliases ({
>    alsaUtils = alsa-utils; # Added 2021-06-10
>    angelfish = libsForQt5.kdeGear.angelfish; # Added 2021-10-06
>    ansible_2_12 = throw "Ansible 2.12 goes end of life in 2023/05 and can't be supported throughout the 23.05 release cycle"; # Added 2023-05-16
> +  apacheAnt_1_9 = throw "Ant 1.9 has been removed since it's not used in nixpkgs anymore"; # Added 2023-11-12

We can do that but it's weird to alias ant 1.9 to ant 1.10. Did we do that in other cases? If it's the convention I have no problem to follow it.
