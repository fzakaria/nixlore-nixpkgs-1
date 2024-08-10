From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: 1.5.1 -> 2.0.0
Date: Sat, 10 Aug 2024 15:00:49 +0000
Message-ID: <333345.rc1712659588@nixpkgs.nixlore.dev>
In-Reply-To: <333345.patch.4e32fc40570e@nixpkgs.nixlore.dev>
References: <333345@nixpkgs.nixlore.dev> <333345.patch.4e32fc40570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333345#discussion_r1712659588
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = if (withSubmodules) then
>        "sha256-GY5jjJzaENL3ftuU5KpEZAmEZgyFRtLwGVg3W1e/4Ho="

This other `withSubmodules` hash is now

`sha256-fVSpBVmjeP5pwkSPhhSCfBaEr/FEtA82mQOe/cHFh0A=`
