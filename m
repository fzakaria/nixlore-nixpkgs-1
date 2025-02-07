From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Fri, 07 Feb 2025 05:34:03 +0000
Message-ID: <379994.rc1945977059@nixpkgs.nixlore.dev>
In-Reply-To: <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r1945977059
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    repo = "HyprPanel";
> +    rev = "6b846b97097ba6cae627630ead88774b15af887e";
> +    hash = "sha256-1zCjMuRrxrsFgl8FH/pjwyM9dxoiQDc3SgrjGqOGv/c=";
> +  };
> +
> +  patches = [
> +    # please merge https://github.com/NixOS/nixpkgs/pull/374302
> +    ./remove-tray.patch

Please merge https://github.com/NixOS/nixpkgs/pull/374302 so I don't have to remove tray functionality
