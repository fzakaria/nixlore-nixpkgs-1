From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Wed, 01 Oct 2025 12:07:36 +0000
Message-ID: <377643.rc2394347914@nixpkgs.nixlore.dev>
In-Reply-To: <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2394347914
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

having the default package be without any audio doesn't make sense tbh.
i'd go for having a sensible default package and then allowing people to create the own version by calling the derivation with different arguments.
