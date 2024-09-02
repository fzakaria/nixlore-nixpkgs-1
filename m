From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postmoogle: init at 0.9.21
Date: Mon, 02 Sep 2024 13:35:48 +0000
Message-ID: <338979.rc1740938376@nixpkgs.nixlore.dev>
In-Reply-To: <338979.patch.728043e8d709@nixpkgs.nixlore.dev>
References: <338979@nixpkgs.nixlore.dev> <338979.patch.728043e8d709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338979#discussion_r1740938376
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postmoogle/package.nix b/pkgs/by-name/po/postmoogle/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "postmoogle";
> +    rev = "v${version}";
> +    hash = "sha256-/AuxrIvxoKb08uf4EOYXorl7vJ99KgEH9DZYLidDzI4=";
> +  };
> +
> +  CGO_ENABLED = 0;
> +
> +  tags = [ "goolm" ];

According to https://github.com/etkecc/postmoogle/blob/fd94406649fb340ae3e56e8b8e30fe1a5077f0c7/justfile

timetzdata is also built. Why not include it.
