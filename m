From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kasmvnc: init at 1.3.3
Date: Wed, 11 Dec 2024 00:47:59 +0000
Message-ID: <363943.rc1879149355@nixpkgs.nixlore.dev>
In-Reply-To: <363943.patch.890b6a4c2f3d@nixpkgs.nixlore.dev>
References: <363943@nixpkgs.nixlore.dev> <363943.patch.890b6a4c2f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363943#discussion_r1879149355
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasmvnc-xvnc/package.nix b/pkgs/by-name/ka/kasmvnc-xvnc/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    "--with-xkb-path=/usr/share/X11/xkb"
> +    "--with-xkb-output=/var/lib/xkb"
> +    "--with-xkb-bin-directory=/usr/bin"
> +    "--with-serverconfig-path=/usr/lib/xorg"
> +    "--with-dri-driver-path=/usr/lib/dri"
> +  ];
> +
> +  configureScript = "./configure";

I'm pretty sure that's the default?
