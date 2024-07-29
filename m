From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots_0_18: init at 0.18.0
Date: Mon, 29 Jul 2024 02:17:23 +0000
Message-ID: <330630.rc1694429280@nixpkgs.nixlore.dev>
In-Reply-To: <330630.patch.febcfca9ce1f@nixpkgs.nixlore.dev>
References: <330630@nixpkgs.nixlore.dev> <330630.patch.febcfca9ce1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330630#discussion_r1694429280
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -137,5 +138,19 @@ rec {
> [...]
> +      ffmpeg
> +      libliftoff
> +      libdisplay-info
> +      lcms2
> +    ];
> +  };
> +
> +  wlroots = wlroots_0_18;

Are you sure you want to change the default immediately?
