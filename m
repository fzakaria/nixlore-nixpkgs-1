From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Fri, 27 Sep 2024 09:13:19 +0000
Message-ID: <344687.rc1778300639@nixpkgs.nixlore.dev>
In-Reply-To: <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1778300639
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  stdenv,
> +  makeWrapper,
> +  pkg-config,
> +  systemd,
> +  zulu17,

Maybe we can override it to zulu17 in pkgs/all-packages.nix. Just like https://github.com/NixOS/nixpkgs/blob/a26c20910e1d1ad5e07b7d0f094e34c6e29ebeb9/pkgs/top-level/all-packages.nix#L39199
