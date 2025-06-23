From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroveil: init at 0-unstable-2025-05-28
Date: Mon, 23 Jun 2025 19:02:30 +0000
Message-ID: <419051.rc2162347942@nixpkgs.nixlore.dev>
In-Reply-To: <419051.rc2160427924@nixpkgs.nixlore.dev>
References: <419051@nixpkgs.nixlore.dev> <419051.rc2160427924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419051#discussion_r2162347942
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroveil/package.nix b/pkgs/by-name/py/pyroveil/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  init = ./init.sh;
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/pyroveil"
> +    cp -r ../hacks "$out/share/pyroveil"
> +    install -D "$init" "$out/bin/pyroveil-init"

Do you have any link, why I should not use env in such cases?
