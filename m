From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Fri, 10 Jan 2025 20:48:13 +0000
Message-ID: <369915.rc1911329585@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc1908704285@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc1908704285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r1911329585
X-GitHub-Login: orvitpng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  xrandr,
> +
> +  jdks ? [
> +    jdk21
> +    jdk17
> +    jdk8
> +  ],
> +  enableTweaks ? stdenv.hostPlatform.isLinux,

Yes, now that I think back on it, gamemode being a compile dependency would make separating it be useful.
