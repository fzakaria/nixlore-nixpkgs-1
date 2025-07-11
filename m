From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Fri, 11 Jul 2025 16:11:37 +0000
Message-ID: <423177.rc2201149578@nixpkgs.nixlore.dev>
In-Reply-To: <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2201149578
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    strictDeps = true;
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    buildInputs = [ ncurses ];
> +
> +    meta = {
> +      description = "Collection of color schemes for various terminal emulators, including Gnome Terminal, Pantheon Terminal, Tilix, XFCE4 Terminal and iTerm on macOS";

this description is kinda long, maybe save listing the support terminals for the long description?
```suggestion
      description = "Collection of color schemes for various terminal emulators";
```
