From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: init at 1.2.76
Date: Tue, 19 Nov 2024 17:56:47 +0000
Message-ID: <353897.rc1848815080@nixpkgs.nixlore.dev>
In-Reply-To: <353897@nixpkgs.nixlore.dev>
References: <353897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353897#discussion_r1848815080
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
> @@ -1,73 +1,89 @@
> [...]
> +      libGL
> +      SDL2
> +    ]
> +    ++ lib.optional (!stdenv.isDarwin) [
> +      udev
> +      pulseaudio
> +    ]
> +    ++ lib.optional stdenv.isDarwin [ darwin.moltenvk ];

ofborg reports there is no `darwin.moltenvk`
