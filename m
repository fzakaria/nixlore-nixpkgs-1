From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Wed, 25 Dec 2024 18:02:01 +0000
Message-ID: <368017.rc1897440366@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1897055600@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1897055600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1897440366
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    dbus
> +    dbus.lib
> +    fontconfig
> +    fontconfig.lib
> +    stdenv.cc.cc.lib

Thanks! Still pretty new to Nix packaging. I'll make this change.
