From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtklock: 2.1.0 -> 3.0.0; gtk-session-lock: init at 0.2.0
Date: Mon, 22 Apr 2024 15:54:19 +0000
Message-ID: <305361.rc1574998788@nixpkgs.nixlore.dev>
In-Reply-To: <305361.patch.8ff422e5d541@nixpkgs.nixlore.dev>
References: <305361@nixpkgs.nixlore.dev> <305361.patch.8ff422e5d541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305361#discussion_r1574998788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-session-lock/package.nix b/pkgs/by-name/gt/gtk-session-lock/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://github.com/Cu3PO42/gtk-session-lock";
> +    # The author stated "GTK Session Lock is licensed under the GNU General
> +    # Public License version 3.0 or any later version approved by me (Cu3PO42)."
> +    # Since we don't know if the author will approve later versions, we mark gpl3Only
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ aleksana ];
> +    platforms = lib.platforms.unix;
> +    badPlatforms = lib.platforms.darwin;

If we set badPlatforms Darwin, we might as well reduce platforms to Linux.
