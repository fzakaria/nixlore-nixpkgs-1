From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] android-translation-layer: init at 0-unstable-2025-07-14
Date: Wed, 30 Jul 2025 19:45:07 +0000
Message-ID: <357220.rc2243703628@nixpkgs.nixlore.dev>
In-Reply-To: <357220.patch.ca255779a78f@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev> <357220.patch.ca255779a78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220#discussion_r2243703628
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/android-translation-layer.nix b/nixos/tests/android-translation-layer.nix
> @@ -0,0 +1,40 @@
> +{ pkgs, lib, ... }:
> +let
> +  # Example Android app
> +  demoApp = pkgs.fetchurl {
> +    url = "https://gitlab.com/android_translation_layer/atl_test_apks/-/raw/master/demo_app.apk";

Not pinning it to a commit hash will likely break it at some point.
