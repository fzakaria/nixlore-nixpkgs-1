From: "rdmark" <rdmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 4.2.0 -> 4.2.3
Date: Tue, 15 Apr 2025 20:48:07 +0000
Message-ID: <398742.rc2045459033@nixpkgs.nixlore.dev>
In-Reply-To: <398742.patch.82c87ea0c7a1@nixpkgs.nixlore.dev>
References: <398742@nixpkgs.nixlore.dev> <398742.patch.82c87ea0c7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398742#discussion_r2045459033
X-GitHub-Login: rdmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -80,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dwith-cracklib=true"
>      "-Dwith-cracklib-path=${cracklib.out}"
>      "-Dwith-docbook-path=${docbook-xsl-nons.out}/share/xml/docbook-xsl-nons/"

Docbook is no longer needed. We use cmark for man page generation now.
