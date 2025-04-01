From: "rdmark" <rdmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 4.1.2 -> 4.2.0
Date: Tue, 01 Apr 2025 05:54:21 +0000
Message-ID: <394933.rc2022188265@nixpkgs.nixlore.dev>
In-Reply-To: <394933.patch.5ecb2f292979@nixpkgs.nixlore.dev>
References: <394933@nixpkgs.nixlore.dev> <394933.patch.5ecb2f292979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394933#discussion_r2022188265
X-GitHub-Login: rdmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -60,10 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
>      dbus
>      docbook-xsl-nons
>      libxslt

These (Docbook and xslt) are not needed anymore for netatalk 4.2.0.

Instead, please add `cmark` (or `cmark-gfm`) to this list. This is what we use now for generating roff man pages from Markdown.
