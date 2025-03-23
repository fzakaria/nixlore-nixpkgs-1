From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-preview: init at 6.4.0, xreader: enable introspection
Date: Sun, 23 Mar 2025 11:29:43 +0000
Message-ID: <391701.rc2009085062@nixpkgs.nixlore.dev>
In-Reply-To: <391701.patch.5f653f9640bf@nixpkgs.nixlore.dev>
References: <391701@nixpkgs.nixlore.dev> <391701.patch.5f653f9640bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391701#discussion_r2009085062
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
> +  PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "${placeholder "out"}/share/gir-1.0";
> +  PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "${placeholder "out"}/lib/girepository-1.0";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/linuxmint/nemo-extensions/tree/master/nemo-preview";
> +    description = "A quick previewer for Nemo, the Cinnamon desktop file manager.";

```suggestion
    description = "Quick previewer for Nemo, the Cinnamon desktop file manager";
```
To comply with the style guide
