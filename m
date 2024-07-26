From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 23:45:07 +0000
Message-ID: <326623.rc1693694283@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693659714@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693659714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693694283
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    git
> +
> +    python3.pkgs.wrapPython
> +    python3.pkgs.docutils
> +    python3.pkgs.jinja2
> +    python3.pkgs.dbus-python
> +    wrapGAppsHook3
> +    gobject-introspection.dev

Removed `.dev`, yet it is consciously on `nativeBuildInputs`
