From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.pulseaudio: remove `with lib;`
Date: Sun, 25 Aug 2024 12:27:25 +0000
Message-ID: <337088.rc1730326334@nixpkgs.nixlore.dev>
In-Reply-To: <337088.patch.18485b25adf2@nixpkgs.nixlore.dev>
References: <337088@nixpkgs.nixlore.dev> <337088.patch.18485b25adf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337088#discussion_r1730326334
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -1,17 +1,14 @@
>  { config, lib, pkgs, ... }:
> -
>  with pkgs;

While we're at it, this ugly `with pkgs;` could also be removed.
