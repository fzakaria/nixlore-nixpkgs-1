From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Thu, 29 Aug 2024 06:22:58 +0000
Message-ID: <336638.rc1735632790@nixpkgs.nixlore.dev>
In-Reply-To: <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
References: <336638@nixpkgs.nixlore.dev> <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336638#discussion_r1735632790
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    libunwind
> +    alsa-lib
> +    libidn2
> +    rtmpdump
> +    libpsl
> +    libkrb5
> +    xkeyboard_config
> +    zenity

I think there is no need to add `zenity` to `buildInputs`, it is only used in `substituteInPlace`.
