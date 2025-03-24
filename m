From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-preview: init at 6.4.0, xreader: enable introspection
Date: Mon, 24 Mar 2025 23:57:21 +0000
Message-ID: <391701.rc2011077787@nixpkgs.nixlore.dev>
In-Reply-To: <391701.patch.5f653f9640bf@nixpkgs.nixlore.dev>
References: <391701@nixpkgs.nixlore.dev> <391701.patch.5f653f9640bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391701#discussion_r2011077787
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  nativeBuildInputs = [
> +    wrapGAppsHook3
> +    gobject-introspection
> +    meson
> +    pkg-config
> +    glib
> +    ninja
> +    xreader

This likely belongs to `buildInputs`, meson looks for `xreader-document-1.5` and `xreader-view-1.5` from the host.
