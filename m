From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] xdg-desktop-portal: 1.18.4 -> 1.20.0
Date: Mon, 10 Mar 2025 09:53:44 +0000
Message-ID: <387894.rc1986955448@nixpkgs.nixlore.dev>
In-Reply-To: <387894.patch.98b086d6d318@nixpkgs.nixlore.dev>
References: <387894@nixpkgs.nixlore.dev> <387894.patch.98b086d6d318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387894#discussion_r1986955448
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -97,17 +109,13 @@ stdenv.mkDerivation (finalAttrs: {
>        json-glib
>        libportal

This is not needed since 1.20.0 https://github.com/flatpak/xdg-desktop-portal/commit/8ad6aeec9608271d12d483b61838e3cc0b07284a
