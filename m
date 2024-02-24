From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 16:16:45 +0000
Message-ID: <291129.rc1501611707@nixpkgs.nixlore.dev>
In-Reply-To: <291129.rc1501560261@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev> <291129.rc1501560261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#discussion_r1501611707
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    curl
> +    dbus
> +    udev
> +    libdecor
> +    pipewire
> +    libpulseaudio
> +  ];
> +  dlopenPropagatedBuildInputs = [ libGL libX11 ];

Neat! :)
