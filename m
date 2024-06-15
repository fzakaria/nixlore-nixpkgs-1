From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcaselector: move makeWrapper to preFixup
Date: Sat, 15 Jun 2024 21:26:07 +0000
Message-ID: <320069.r2120982051@nixpkgs.nixlore.dev>
In-Reply-To: <320069@nixpkgs.nixlore.dev>
References: <320069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320069#pullrequestreview-2120982051
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

wrapping seems fine now
```
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/ns7vswbn2xd04n2fp2c3d1vli895gbnh-openjdk-21+35/bin/java' \
    --add-flags '-jar /nix/store/zzrvyysdnf8srkh2qjc2f77bl8nqhqj7-mcaselector-2.4/lib/mcaselector/mcaselector.jar' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/kiw21a3r5dbr60x7f3hw4xxs4926380a-librsvg-2.58.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0/share/gsettings-schemas/gsettings-desktop-schemas-46.0:/nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41'
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
```

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
