From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] SDL2: 2.30.6 -> 2.30.9
Date: Sun, 29 Sep 2024 12:55:22 +0000
Message-ID: <340077.rc1780039168@nixpkgs.nixlore.dev>
In-Reply-To: <340077.rc1752243090@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev> <340077.rc1752243090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077#discussion_r1780039168
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
> @@ -63,6 +63,41 @@
>  # SDL expression too
>  let
>    inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
> +  dlopenPropagatedBuildInputs =
> +    [ ]

Done
