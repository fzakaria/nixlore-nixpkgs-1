From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pipewire 0.3.83
Date: Fri, 20 Oct 2023 09:58:18 +0000
Message-ID: <262148.rc1366755069@nixpkgs.nixlore.dev>
In-Reply-To: <262148.patch.ff44e8ab072d@nixpkgs.nixlore.dev>
References: <262148@nixpkgs.nixlore.dev> <262148.patch.ff44e8ab072d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262148#discussion_r1366755069
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -170,9 +158,7 @@ let
>        "-Dudevrulesdir=lib/udev/rules.d"
>        "-Dinstalled_tests=enabled"
>        "-Dinstalled_test_prefix=${placeholder "installedTests"}"
> -      "-Dpipewire_pulse_prefix=${placeholder "pulse"}"
>        "-Dlibjack-path=${placeholder "jack"}/lib"
> -      "-Dlibv4l2-path=${placeholder "out"}/lib"

Did you verify that v4l2 still works the way it is intended?
