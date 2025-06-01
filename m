From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: remove systemd and dbus dependencies
Date: Sun, 01 Jun 2025 17:54:23 +0000
Message-ID: <412935.rc2119382356@nixpkgs.nixlore.dev>
In-Reply-To: <412935.patch.e82b31a001a6@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev> <412935.patch.e82b31a001a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935#discussion_r2119382356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
> @@ -87,9 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
>        avahi
>        libstemmer
>        dbus

By the way, dbus is probably optional as well: https://github.com/GNOME/tinysparql/blob/8b3ceebb90dcd0d874485fbe46234e26213b6309/meson.build#L277
