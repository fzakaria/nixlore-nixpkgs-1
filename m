From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Fri, 21 Jun 2024 03:20:19 +0000
Message-ID: <307068.rc1648366562@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1648366562
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0017-meson.build-do-not-create-systemdstatedir.patch b/pkgs/os-specific/linux/systemd/0017-meson.build-do-not-create-systemdstatedir.patch
> @@ -8,14 +8,14 @@ Subject: [PATCH] meson.build: do not create systemdstatedir
> [...]
> +@@ -2652,7 +2652,6 @@ install_data('LICENSE.GPL2',
>   install_subdir('LICENSES',
>                  install_dir : docdir)
>   
>  -install_emptydir(systemdstatedir)
>   
> - ############################################################
> + #####################################################################

It got longer somehow.
