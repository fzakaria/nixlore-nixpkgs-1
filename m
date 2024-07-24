From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-shell: init package and module
Date: Wed, 24 Jul 2024 15:15:31 +0000
Message-ID: <329677.rc1690002661@nixpkgs.nixlore.dev>
In-Reply-To: <329677.patch.3717794dae63@nixpkgs.nixlore.dev>
References: <329677@nixpkgs.nixlore.dev> <329677.patch.3717794dae63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329677#discussion_r1690002661
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/way-shell/package.nix b/pkgs/by-name/wa/way-shell/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    wayland-protocols
> +    wireplumber
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  postInstall = ''
> +    make $makeFlags install-gschema

installFlags, maybe?
