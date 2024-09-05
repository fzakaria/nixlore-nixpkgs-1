From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: 1.5.1 -> 2.0.0
Date: Thu, 05 Sep 2024 22:56:55 +0000
Message-ID: <333345.rc1746285402@nixpkgs.nixlore.dev>
In-Reply-To: <333345.rc1712659588@nixpkgs.nixlore.dev>
References: <333345@nixpkgs.nixlore.dev> <333345.rc1712659588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333345#discussion_r1746285402
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = if (withSubmodules) then
>        "sha256-GY5jjJzaENL3ftuU5KpEZAmEZgyFRtLwGVg3W1e/4Ho="

Probably best to close this one and file your own PR.
