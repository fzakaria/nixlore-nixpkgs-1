From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: unstable-2023-04-10
Date: Wed, 15 Nov 2023 21:04:11 +0000
Message-ID: <267729.rc1394799689@nixpkgs.nixlore.dev>
In-Reply-To: <267729.r1732987558@nixpkgs.nixlore.dev>
References: <267729@nixpkgs.nixlore.dev> <267729.r1732987558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267729#discussion_r1394799689
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/universal-android-debloater/default.nix b/pkgs/misc/universal-android-debloater/default.nix
> @@ -0,0 +1,59 @@
> +{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }

This should not be done in `nixpkgs`. Instead, every required package should be an argument here. That way, they can be overridden if necessary
