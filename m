From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Tue, 14 Oct 2025 19:00:32 +0000
Message-ID: <377643.rc2430148206@nixpkgs.nixlore.dev>
In-Reply-To: <377643.rc2394347914@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.rc2394347914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2430148206
X-GitHub-Login: GrimmTheShrimp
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

no audio by default on a DAW feels wrong... Should probably at least enable that.
