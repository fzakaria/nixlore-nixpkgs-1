From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Mon, 28 Oct 2024 15:20:00 +0000
Message-ID: <335846.rc1819264101@nixpkgs.nixlore.dev>
In-Reply-To: <335846.rc1818157137@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.rc1818157137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1819264101
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # Scripts
> +    cp script/autotier-init-dirs $out/bin/
> +    chmod 755 $out/bin/autotier-init-dirs
> +
> +    # Default config
> +    mkdir -p $out/etc
> +    cp -n doc/autotier.conf.template $out/etc/autotier.conf
> +  '';

Should I use install if I have multiple files and call it multiple times or use cp with a *?
