From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trgui-ng: init at 1.4.0-unstable-2025-05-18
Date: Thu, 26 Jun 2025 20:08:57 +0000
Message-ID: <408232.rc2169892123@nixpkgs.nixlore.dev>
In-Reply-To: <408232.patch.094c27f02320@nixpkgs.nixlore.dev>
References: <408232@nixpkgs.nixlore.dev> <408232.patch.094c27f02320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408232#discussion_r2169892123
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  nix-update-script,
> +  openssl,
> +  pkg-config,
> +  rustPlatform,
> +  webkitgtk_4_1,
> +}:
> +let
> +  version = "1.4.0-unstable-2025-05-18";

What is the reason for using the unstable version over 1.4.0?
