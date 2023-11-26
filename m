From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: /lib/libexec -> /libexec
Date: Sun, 26 Nov 2023 15:52:10 +0000
Message-ID: <270058.rc1405424189@nixpkgs.nixlore.dev>
In-Reply-To: <270058.patch.54c8998ba18d@nixpkgs.nixlore.dev>
References: <270058@nixpkgs.nixlore.dev> <270058.patch.54c8998ba18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270058#discussion_r1405424189
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -45,7 +45,7 @@ in
>          GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" "/lib/gtk-4.0" ];
>          XDG_CONFIG_DIRS = [ "/etc/xdg" ];
>          XDG_DATA_DIRS = [ "/share" ];
> -        LIBEXEC_PATH = [ "/lib/libexec" ];

If this does not exist, and hasn't been causing issues, can we just drop it?
