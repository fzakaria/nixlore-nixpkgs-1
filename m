From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 08:27:13 +0000
Message-ID: <322521.rc1658347575@nixpkgs.nixlore.dev>
In-Reply-To: <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1658347575
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1,109 +1,727 @@
> [...]
> +  });
> +
> +  fontbhlucidatypewriter100dpi = prev.fontbhlucidatypewriter100dpi.overrideAttrs (attrs: {
> +    meta = attrs.meta // {
> +      # only includes a copyright
> +      license = lib.licenses.unfree;
> +    };
> +  });

These have previously been covered here: https://github.com/NixOS/nixpkgs/issues/99014. See especially https://github.com/NixOS/nixpkgs/issues/99014#issuecomment-827859023. It looks like it may be a casualty of repository splitting. I think these are as fine as the other Lucida fonts, and Debian and Fedora have them marked accordingly.
