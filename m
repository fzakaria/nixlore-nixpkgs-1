From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: remove systemd and dbus dependencies
Date: Sun, 01 Jun 2025 20:11:54 +0000
Message-ID: <412935.rc2119540672@nixpkgs.nixlore.dev>
In-Reply-To: <412935.rc2119382330@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev> <412935.rc2119382330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935#discussion_r2119540672
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
> @@ -87,9 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
>        avahi
>        libstemmer
>        dbus
> -    ]

This particular case might be fixed by https://github.com/NixOS/nixfmt/pull/307
