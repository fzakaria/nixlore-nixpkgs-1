From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypertimer: init at 0.2.3
Date: Mon, 09 Dec 2024 02:02:28 +0000
Message-ID: <363006.rc1875172615@nixpkgs.nixlore.dev>
In-Reply-To: <363006.patch.616982e9828a@nixpkgs.nixlore.dev>
References: <363006@nixpkgs.nixlore.dev> <363006.patch.616982e9828a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363006#discussion_r1875172615
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypertimer/package.nix b/pkgs/by-name/hy/hypertimer/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  postBuild = ''
> +    printf "[Desktop Entry]
> +    Name=Hypertimer
> +    Exec=$out/bin/hypertimer
> +    Icon=hypertimer
> +    Terminal=false
> +    Type=Application" > hypertimer.desktop
> +  '';

[makeDesktopItem](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-makeDesktopItem) would be better
