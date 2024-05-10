From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goofcord: init at 1.4.2
Date: Fri, 10 May 2024 23:25:05 +0000
Message-ID: <310646.rc1597296806@nixpkgs.nixlore.dev>
In-Reply-To: <310646.patch.fcd9efc71834@nixpkgs.nixlore.dev>
References: <310646@nixpkgs.nixlore.dev> <310646.patch.fcd9efc71834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310646#discussion_r1597296806
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goofcord/package.nix b/pkgs/by-name/go/goofcord/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  systemd,
> +  xdg-utils,
> +  xorg,
> +  wayland,
> +  pipewire,
> +}:
> +
> +stdenv.mkDerivation rec {

Maybe consider using `finalAttrs`?
