From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azote: init at 1.12.9
Date: Wed, 29 May 2024 06:20:30 +0000
Message-ID: <315453.rc1618262237@nixpkgs.nixlore.dev>
In-Reply-To: <315453.rc1618081015@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev> <315453.rc1618081015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453#discussion_r1618262237
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  buildInputs = [
> +    gtk3
> +    libappindicator-gtk3
> +  ];
> +
> +  prePatch =
> +    # FIXME: not replacing full lines due to escaping issues

Ah, (home-manager's) sway module don't actually put `swaybg` in `$PATH` so I thought I can do this, so should I leave it as is? But then it won't work out of the box...
