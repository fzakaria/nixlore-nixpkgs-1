From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aegisub: 3.3.3 -> feature_11
Date: Fri, 05 Apr 2024 03:47:04 +0000
Message-ID: <301606.rc1552792893@nixpkgs.nixlore.dev>
In-Reply-To: <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev> <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606#discussion_r1552792893
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -2,162 +2,214 @@
> [...]
> +      zlib
> +      libX11
> +    ]
> +    ++ optional alsaSupport alsa-lib
> +    ++ optional openalSupport openal
> +    ++ optional portaudioSupport portaudio
> +    ++ optional pulseaudioSupport libpulseaudio
> +    ++ optional spellcheckSupport hunspell;

I don't see the darwin frameworks any more: did you drop darwin support?
