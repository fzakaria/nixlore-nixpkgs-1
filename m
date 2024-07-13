From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:49:52 +0000
Message-ID: <307068.rc1676923123@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676923123
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -96,6 +96,7 @@ in {
>        "systemd-journald@.service"
>        "systemd-journal-flush.service"
>        "systemd-journal-catalog-update.service"
> +      "systemd-journald-sync@.service"

No specific docs; main docs are https://www.freedesktop.org/software/systemd/man/latest/systemd-journald.service.html

Source is https://github.com/systemd/systemd/blob/main/units/systemd-journald-sync%40.service
