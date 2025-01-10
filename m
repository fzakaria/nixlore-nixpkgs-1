From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Fri, 10 Jan 2025 09:47:51 +0000
Message-ID: <369915.rc1910107295@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc1908704285@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc1908704285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r1910107295
X-GitHub-Login: LordMZTE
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

Well, I just don't think it makes much sense to mix the compile-time gamemode support option with the purely runtime mangohud support that only affects the wrapper, but sure.
