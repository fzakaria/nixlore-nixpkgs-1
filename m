From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 12 May 2024 10:55:01 +0000
Message-ID: <310978.rc1597611528@nixpkgs.nixlore.dev>
In-Reply-To: <310978.rc1597573102@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev> <310978.rc1597573102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#discussion_r1597611528
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -24,14 +26,23 @@
>          '';
>        };
>  
> +      enableSSHSupport = lib.mkOption {

Changed in the latest commit
