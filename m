From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Tue, 06 May 2025 20:36:22 +0000
Message-ID: <396644.rc2076242679@nixpkgs.nixlore.dev>
In-Reply-To: <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2076242679
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  meta = {
> +    description = "Universal editor for all your 2D needs";
> +    longDescription = ''
> +      PixiEditor is a universal 2D platform that aims to provide you with tools and features for all your 2D needs.
> +      Create beautiful sprites for your games, animations, edit images, create logos. All packed in an eye-friendly dark theme
> +    '';
> +    homepage = "https://pixieditor.net/";
> +    # "https://github.com/PixiEditor/PixiEditor-development-channel/releases/tag/${finalAttrs.version}";

Is this comment supposed to still be here? If so, maybe add a note about it, and/or just link to the releases page instead of a specific release with the `finalAttrs.version`, which isn't any use in the comment anyways.
