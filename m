From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 08:35:57 +0000
Message-ID: <322521.rc1658357780@nixpkgs.nixlore.dev>
In-Reply-To: <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1658357780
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

In the same way that submitting code to Nixpkgs intended for inclusion in its public releases constitutes obvious intent to license your code under the terms those public releases are released under, I’m quite sure the same applies here.
