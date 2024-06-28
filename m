From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 12:22:49 +0000
Message-ID: <322521.rc1658663401@nixpkgs.nixlore.dev>
In-Reply-To: <322521.rc1658357780@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.rc1658357780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1658663401
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -134,171 +752,146 @@ self: super:
> [...]
> +        smlnj
> +        hpndSellVariant
> +        bsdOriginalUC
> +        bsd2
> +        # lib/font/fontfile/gunzip.c
> +        # > intended for inclusion in X11 public releases.
> +        # as well as the last license in COPYING grants no freedoms
> +        unfree

I think that interpretation is reading too much into the notice, but perhaps it’d be a good idea to report this upstream as well? It’s at least more ambiguous than the Fujitsu stuff.
