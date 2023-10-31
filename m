From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Tue, 31 Oct 2023 10:12:49 +0000
Message-ID: <262789.rc1377349897@nixpkgs.nixlore.dev>
In-Reply-To: <262789.patch.9e046794a8a9@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.patch.9e046794a8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1377349897
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
> @@ -0,0 +1,54 @@
> +{ lib
> +, runCommand
> +, xorg

nit: can be replaced with `lndir` directly
