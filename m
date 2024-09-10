From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: remove `with lib;`
Date: Tue, 10 Sep 2024 19:36:30 +0000
Message-ID: <339102.rc1752627247@nixpkgs.nixlore.dev>
In-Reply-To: <339102.rc1745939900@nixpkgs.nixlore.dev>
References: <339102@nixpkgs.nixlore.dev> <339102.rc1745939900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339102#discussion_r1752627247
X-GitHub-Login: Stunkymonkey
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

should be resolved.
