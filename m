From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Mon, 01 Jan 2024 20:29:59 +0000
Message-ID: <277255.rc1439081215@nixpkgs.nixlore.dev>
In-Reply-To: <277255.rc1439079891@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev> <277255.rc1439079891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#discussion_r1439081215
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfox/package.nix b/pkgs/by-name/ou/outfox/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    freetype
> +    libjack2
> +    libglvnd
> +    libpulseaudio
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/opt/OutFox

Swapped that out, thanks.
