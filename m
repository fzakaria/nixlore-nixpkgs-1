From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polychromatic: 0.8.0 -> 0.9.1
Date: Tue, 28 May 2024 20:20:43 +0000
Message-ID: <306509.rc1617847185@nixpkgs.nixlore.dev>
In-Reply-To: <306509.patch.3ef476f22b01@nixpkgs.nixlore.dev>
References: <306509@nixpkgs.nixlore.dev> <306509.patch.3ef476f22b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306509#discussion_r1617847185
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -1,33 +1,34 @@
> [...]
> +  gettext,
> +  imagemagick,
> +  ninja,
> +  meson,
> +  sassc,
> +  python3Packages,
> +  gobject-introspection,
> +  wrapGAppsHook,

```suggestion
  wrapGAppsHook3,
```

> error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "wrapGAppsHook" at /home/sebtm/.cache/nixpkgs-review/pr-306509/nixpkgs/pkgs/applications/misc/polychromatic/default.nix:14, did you mean "wrapGAppsHook3", "wrapGAppsHook4" or "wrapQtAppsHook"?'

Checked `libayatana-appindicator` still using gtk3 (or 2) ✌🏻
