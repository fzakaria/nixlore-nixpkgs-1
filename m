From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resonance: init at 0-unstable-2023-06-06
Date: Fri, 02 Feb 2024 01:32:13 +0000
Message-ID: <285241.rc1475408440@nixpkgs.nixlore.dev>
In-Reply-To: <285241.patch.8c55ddd36700@nixpkgs.nixlore.dev>
References: <285241@nixpkgs.nixlore.dev> <285241.patch.8c55ddd36700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285241#discussion_r1475408440
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    desktop-file-utils
> +    glib
> +    gtk4
> +    libadwaita
> +    libxml2
> +    meson
> +    ninja
> +    openssl

Some of these seem a bit weird to me. In particular, why would `dbus`, `glib`, `gtk4`, `libadwaita`, `libxml` and `openssl` be needed as `nativeBuildInputs`, rather than `buildInputs`? If you're not sure, I think you should try moving them over and see if it still builds.
