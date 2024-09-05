From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: remove `with lib;`
Date: Thu, 05 Sep 2024 17:45:44 +0000
Message-ID: <339102.rc1745939900@nixpkgs.nixlore.dev>
In-Reply-To: <339102.patch.e3ee1a97d4a5@nixpkgs.nixlore.dev>
References: <339102@nixpkgs.nixlore.dev> <339102.patch.e3ee1a97d4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339102#discussion_r1745939900
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -535,28 +531,28 @@ in
> [...]
>          [ { source = pkgs.memtest86 + "/memtest.bin";
>              target = "boot/memtest.bin";
>            }
>          ]
>        '';
>        description = ''
> -        This option lists files to be copied to fixed locations in the
> +        This option lib.lists files to be copied to fixed locations in the

revert
