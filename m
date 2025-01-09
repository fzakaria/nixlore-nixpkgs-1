From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Thu, 09 Jan 2025 16:37:53 +0000
Message-ID: <369915.rc1909137266@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc1908704285@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc1908704285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r1909137266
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

I personally don't see a problem with merging them together, since they can just be disabled in the GUI itself. Secondly, while separating them isn't terrible, if we were to extrapolate to dealing with 15 tweaks, adding 15 different options would be gratuitous. However, if you think this is the better approach, I'm fine with that.
