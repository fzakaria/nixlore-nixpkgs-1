From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] songrec: 0.3.3 -> 0.4.1
Date: Wed, 17 Jan 2024 10:36:06 +0000
Message-ID: <276633.rc1455198379@nixpkgs.nixlore.dev>
In-Reply-To: <276633.patch.55db691b5eb0@nixpkgs.nixlore.dev>
References: <276633@nixpkgs.nixlore.dev> <276633.patch.55db691b5eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276633#discussion_r1455198379
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/songrec/default.nix b/pkgs/applications/audio/songrec/default.nix
> @@ -7,24 +7,32 @@
> [...]
>  , dbus
> +, libpulseaudio
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "songrec";
> -  version = "0.3.3";
> +  version = "0.4.0";

Please change to 0.4.1.
