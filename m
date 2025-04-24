From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 20:38:50 +0000
Message-ID: <401497.rc2059193247@nixpkgs.nixlore.dev>
In-Reply-To: <401497.rc2059188954@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev> <401497.rc2059188954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#discussion_r2059193247
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
> @@ -15,33 +14,17 @@
> [...]
> -    # marketing materials. Another reason to use the Orion Nebula image
> -    # is that it's actually the default wallpaper as configured by the
> -    # `cosmic-bg` package's configuration in upstream [1] [2].
> -    #
> -    # [1]: https://github.com/pop-os/cosmic-bg/blob/epoch-1.0.0-alpha.6/config/src/lib.rs#L142
> -    # [2]: https://github.com/pop-os/cosmic-bg/blob/epoch-1.0.0-alpha.6/data/v1/all#L3
> -    substituteInPlace src/view/mod.rs \
> -      --replace-fail '/usr/share/backgrounds/pop/kate-hazen-COSMIC-desktop-wallpaper.png' "${cosmic-wallpapers}/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg"

Upstream remove the code block.
https://github.com/pop-os/cosmic-workspaces-epoch/commit/588e889e0b4c8686c9e9e40a7a823f9ec89a8e05
