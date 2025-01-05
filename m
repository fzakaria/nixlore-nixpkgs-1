From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev: substitute /usr/bin/cat in rules
Date: Sun, 05 Jan 2025 12:00:04 +0000
Message-ID: <370740.rc1903256071@nixpkgs.nixlore.dev>
In-Reply-To: <370740.rc1903234279@nixpkgs.nixlore.dev>
References: <370740@nixpkgs.nixlore.dev> <370740.rc1903234279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370740#discussion_r1903256071
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -66,6 +66,7 @@ let
>            --replace \"/sbin/blkid \"${pkgs.util-linux}/sbin/blkid \
>            --replace \"/bin/mount \"${pkgs.util-linux}/bin/mount \
>            --replace /usr/bin/readlink ${pkgs.coreutils}/bin/readlink \
> +          --replace /usr/bin/cat ${pkgs.coreutils}/bin/cat \

For me it's valid to do some chore work aside touching code, tho I would place it in a separate commit.
But I am also just a random person :)
