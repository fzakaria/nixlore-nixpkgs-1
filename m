From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ilia: init at 3.1
Date: Tue, 11 Mar 2025 06:53:15 +0000
Message-ID: <380024.rc1988518191@nixpkgs.nixlore.dev>
In-Reply-To: <380024.patch.e86827c89f44@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev> <380024.patch.e86827c89f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024#discussion_r1988518191
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    libgee
> +    ninja
> +    gtk-layer-shell
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share $out/share/glib-2.0/schemas
> +    cp src/ilia $out/share

Can you use `install` directly?
