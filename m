From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigment: init at 0.5.0
Date: Sun, 22 Jun 2025 16:22:14 +0000
Message-ID: <418893.rc2160395631@nixpkgs.nixlore.dev>
In-Reply-To: <418893.rc2160261367@nixpkgs.nixlore.dev>
References: <418893@nixpkgs.nixlore.dev> <418893.rc2160261367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418893#discussion_r2160395631
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigment/package.nix b/pkgs/by-name/pi/pigment/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  gobject-introspection,
> +  gtk4,
> +  libadwaita,
> +  nix-update-script,
> +}:
> +let
> +  version = "0.5.0";
> +in

rec brings everything into scope, I personally prefer let in when finalAttrs is unavailable
