From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: init at 1.17.1
Date: Tue, 29 Oct 2024 02:25:55 +0000
Message-ID: <346698.rc1819989858@nixpkgs.nixlore.dev>
In-Reply-To: <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
References: <346698@nixpkgs.nixlore.dev> <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346698#discussion_r1819989858
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    libXtst
> +    libxkbcommon
> +    pugixml
> +    gdk-pixbuf
> +    libnotify
> +    python3
> +    qt6.qtbase
> +  ];

Since you've separated the deps so nicely, you should set `strictDeps = true;`.
