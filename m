From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Thu, 30 Apr 2026 20:47:49 +0000
Message-ID: <299456.rc3170770871@nixpkgs.nixlore.dev>
In-Reply-To: <299456.rc3167223437@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev> <299456.rc3167223437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#discussion_r3170770871
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -197,6 +200,7 @@ in
>              "${config.boot.initrd.systemd.package}/lib/systemd/systemd-vconsole-setup"
>              "${config.boot.initrd.systemd.package.kbd}/bin/setfont"
>              "${config.boot.initrd.systemd.package.kbd}/bin/loadkeys"
> +            "${config.boot.initrd.systemd.package.kbd.gzip}/bin/gzip" # Fonts and keyboard layouts are compressed

removed.
