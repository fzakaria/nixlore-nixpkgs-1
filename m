From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Wed, 01 Oct 2025 12:08:51 +0000
Message-ID: <377643.rc2394350656@nixpkgs.nixlore.dev>
In-Reply-To: <377643.rc2394347914@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.rc2394347914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2394350656
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      perl540
> +      perl540Packages.ListMoreUtils
> +      perl540Packages.XMLParser
> +      portaudio
> +      sndio
> +      suil
> +      winePackage
> +    ];

like if you really wanted to make the most use of this you could have separate flags for jack, alsa and pulseaudio and then a combined withAudio flag that is the true by default.
