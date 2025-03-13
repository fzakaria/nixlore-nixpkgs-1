From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashell: init at 0.3.1
Date: Thu, 13 Mar 2025 12:50:20 +0000
Message-ID: <366601.rc1993455231@nixpkgs.nixlore.dev>
In-Reply-To: <366601.rc1903741870@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev> <366601.rc1903741870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601#discussion_r1993455231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    pipewire
> +    libpulseaudio
> +    wayland
> +    vulkan-loader
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/ashell --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath libs}

Not necessarily, you can also call it manually
