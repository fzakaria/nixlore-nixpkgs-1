From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Tue, 08 Jul 2025 01:15:17 +0000
Message-ID: <423177.rc2191281449@nixpkgs.nixlore.dev>
In-Reply-To: <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2191281449
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    strictDeps = true;
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    buildInputs = [ ncurses ];
> +
> +    meta = {
> +      description = "A collection of color schemes for various terminal emulators, including Gnome Terminal, Pantheon Terminal, Tilix, and XFCE4 Terminal, also compatible with iTerm on macOS";


```suggestion
      description = "Collection of color schemes for various terminal emulators, including Gnome Terminal, Pantheon Terminal, Tilix, XFCE4 Terminal, and iTerm on macOS";
```
