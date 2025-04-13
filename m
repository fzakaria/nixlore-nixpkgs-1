From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Sun, 13 Apr 2025 19:31:50 +0000
Message-ID: <395063.rc2041193681@nixpkgs.nixlore.dev>
In-Reply-To: <395063.rc2041191352@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev> <395063.rc2041191352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#discussion_r2041193681
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gupnp-igd/package.nix b/pkgs/by-name/gu/gupnp-igd/package.nix
> @@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      meson
>      ninja
> +    cmake

You're right :3, removed.
