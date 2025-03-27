From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Thu, 27 Mar 2025 23:43:06 +0000
Message-ID: <388679.rc2017726369@nixpkgs.nixlore.dev>
In-Reply-To: <388679.patch.42a1df4a4f4b@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.patch.42a1df4a4f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r2017726369
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +    atk
> +    cairo
> +    cups
> +    dbus-glib
> +    libnotify
> +    libdrm
> +    libxkbcommon
> +    mesa

this should probably be libgbm instead of mesa
