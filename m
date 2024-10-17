From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-wallpapers: init at 0-unstable-2024-09-27
Date: Thu, 17 Oct 2024 22:24:47 +0000
Message-ID: <348146.rc1805519335@nixpkgs.nixlore.dev>
In-Reply-To: <348146@nixpkgs.nixlore.dev>
References: <348146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348146#discussion_r1805519335
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -147,6 +147,7 @@ in
>          "/etc/gtk-3.0"
>          "/lib" # FIXME: remove and update debug-info.nix
>          "/sbin"
> +        "/share/backgrounds"

This list should be reduced and not be increased, and items in it should be defined in the modules that make uses of them.
