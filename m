From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: migrate to by-name
Date: Sun, 20 Jul 2025 17:09:00 +0000
Message-ID: <425429.rc2217889972@nixpkgs.nixlore.dev>
In-Reply-To: <425429.patch.b5fda38b50f6@nixpkgs.nixlore.dev>
References: <425429@nixpkgs.nixlore.dev> <425429.patch.b5fda38b50f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425429#discussion_r2217889972
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
> @@ -25,41 +24,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Remove when version > 0.111
> -    (fetchpatch {
> -      name = "0002-punes-Updated-code-for-Qt-6.9.0-compatibility.patch";
> -      url = "https://github.com/punesemu/puNES/commit/ff906e0a79eeac9a2d16783e0accf65748bb275e.patch";
> -      hash = "sha256-+s7AdaUBgCseQs6Mxat/cDmQ77s6K6J0fUfyihP82jM=";
> -    })
> -  ];
> -

No reason to not apply them on the Qt5 version as well, less conditional patches are better. Please add them back here.
