From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackhole: init at 0.6.1
Date: Mon, 25 Aug 2025 12:33:51 +0000
Message-ID: <413992.rc2297981203@nixpkgs.nixlore.dev>
In-Reply-To: <413992.rc2297811726@nixpkgs.nixlore.dev>
References: <413992@nixpkgs.nixlore.dev> <413992.rc2297811726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413992#discussion_r2297981203
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackhole/package.nix b/pkgs/by-name/bl/blackhole/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p $out/Library/Audio/Plug-Ins/HAL
> +    ls -la .
> +
> +
> +    mv Products/Release/BlackHole.driver $out/Library/Audio/Plug-Ins/HAL/Blackhole${channel}.driver
> +
> +    # Create a marker file so the derivation produces output
> +    touch $out/.build-completed

https://github.com/NixOS/nixpkgs/pull/413992#discussion_r2297980910
