From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: init at 1.2.76
Date: Wed, 20 Nov 2024 08:16:32 +0000
Message-ID: <353897.rc1849817029@nixpkgs.nixlore.dev>
In-Reply-To: <353897.rc1848815080@nixpkgs.nixlore.dev>
References: <353897@nixpkgs.nixlore.dev> <353897.rc1848815080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353897#discussion_r1849817029
X-GitHub-Login: Kek5chen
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

Oh yea. Seems like it got changed from darwin.moltenvk to moltenvk.
