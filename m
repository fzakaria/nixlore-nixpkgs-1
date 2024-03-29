From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Fri, 29 Mar 2024 23:27:39 +0000
Message-ID: <300104.rc1544949761@nixpkgs.nixlore.dev>
In-Reply-To: <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev> <300104.patch.256bec2353b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#discussion_r1544949761
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrapaper/package.nix b/pkgs/by-name/hy/hydrapaper/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    dbus
> +    appstream
> +    gtk3
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    gtk3

```suggestion

```
Please remove, gtk is only required in nativeBuildInputs
