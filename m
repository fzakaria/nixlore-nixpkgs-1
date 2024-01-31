From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resonance: init at 0-unstable-2023-06-06
Date: Wed, 31 Jan 2024 12:05:17 +0000
Message-ID: <285241.rc1472729176@nixpkgs.nixlore.dev>
In-Reply-To: <285241.rc1472715141@nixpkgs.nixlore.dev>
References: <285241@nixpkgs.nixlore.dev> <285241.rc1472715141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285241#discussion_r1472729176
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  buildInputs = [
> +    dbus
> +    glib
> +    gtk4
> +    libadwaita
> +    openssl
> +    python3

Python3 is in nativeBuildInputs. Why do you also add it in buildInputs?
