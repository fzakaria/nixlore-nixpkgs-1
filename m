From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Sun, 14 Apr 2024 05:45:15 +0000
Message-ID: <303924.rc1564483095@nixpkgs.nixlore.dev>
In-Reply-To: <303924.r1999470479@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.r1999470479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1564483095
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tabby/default.nix b/pkgs/applications/terminal-emulators/tabby/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    libxkbcommon
> +    mesa
> +    expat
> +    xorg.libxcb
> +    alsaLib
> +    libGL
> +    libsecret
> +    musl

glibc and musl required at the same time? That can't be right...
