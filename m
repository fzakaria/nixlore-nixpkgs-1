From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:37:05 +0000
Message-ID: <372979.rc1995897302@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1995859075@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1995859075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995897302
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -268,6 +268,7 @@ in
>          ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
>          ln -s "${systemd}/example/tmpfiles.d/var.conf"
>          ln -s "${systemd}/example/tmpfiles.d/x11.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/provision.conf"

the hosts change is indeed unexpected, we should probably only include the root ssh key thing
