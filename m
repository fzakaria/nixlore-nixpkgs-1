From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: init at 0.1.6
Date: Fri, 12 Jan 2024 22:25:53 +0000
Message-ID: <280599.rc1450980736@nixpkgs.nixlore.dev>
In-Reply-To: <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
References: <280599@nixpkgs.nixlore.dev> <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280599#discussion_r1450980736
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-hello/package.nix b/pkgs/by-name/nw/nwg-hello/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  postInstall = ''
> +    install -D -m 644 -t $out/etc/nwg-hello/ nwg-hello-default.json
> +    install -D -m 644 -t $out/etc/nwg-hello/ nwg-hello-default.css
> +    install -D -m 644 -t $out/etc/nwg-hello/ hyprland.conf
> +    install -D -m 644 -t $out/etc/nwg-hello/ sway-config
> +    install -D -m 644 -t $out/etc/nwg-hello/ README
> +    install -D -m 644 -t $out/usr/share/nwg-hello/ nwg.jpg

Do not use  `/usr`
