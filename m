From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Sun, 08 Jun 2025 11:12:05 +0000
Message-ID: <413357.rc2134631017@nixpkgs.nixlore.dev>
In-Reply-To: <413357.rc2131651809@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.rc2131651809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2134631017
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    protobuf
> +    rustPlatform.cargoSetupHook
> +    rustc
> +    wrapGAppsHook4
> +    blueprint-compiler
> +    desktop-file-utils
> +    glib
> +    gtk4

@pluiedev told me to add these though: "Nitpick: these should also be in nativeBuildInputs since both glib-compile-resources and gtk4-update-icon-cache are used as command-line tools."
