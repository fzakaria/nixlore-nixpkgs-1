From: "mavericm1" <mavericm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Allow setting arbitrary console modes
Date: Thu, 19 Dec 2024 03:37:04 +0000
Message-ID: <332239.rc1891089013@nixpkgs.nixlore.dev>
In-Reply-To: <332239.rc1818008199@nixpkgs.nixlore.dev>
References: <332239@nixpkgs.nixlore.dev> <332239.rc1818008199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332239#discussion_r1891089013
X-GitHub-Login: mavericm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -274,26 +274,32 @@ in
> [...]
> +        either (enum [
> +          "0"
> +          "1"
> +          "2"
> +          "auto"
> +          "max"
> +          "keep"
> +        ]) ints.unsigned;

Sorry to jump in late on this PR but there are other devices which suffer from non native screen orientation and having the option to rotate the screen in all orientations would be beneficial.
