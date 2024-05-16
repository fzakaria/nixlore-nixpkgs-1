From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Thu, 16 May 2024 15:22:22 +0000
Message-ID: <303924.rc1603589297@nixpkgs.nixlore.dev>
In-Reply-To: <303924.rc1603572254@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.rc1603572254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1603589297
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libxkbcommon
> +    mesa
> +    expat
> +    xorg.libxcb
> +    alsa-lib
> +    libGL
> +    libsecret
> +    musl

Yes. Without it, the app launches but the loading bar never finishes.
