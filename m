From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.pulseaudio: remove `with lib;`
Date: Mon, 26 Aug 2024 19:56:33 +0000
Message-ID: <337088.rc1731748806@nixpkgs.nixlore.dev>
In-Reply-To: <337088.rc1730326334@nixpkgs.nixlore.dev>
References: <337088@nixpkgs.nixlore.dev> <337088.rc1730326334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337088#discussion_r1731748806
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -1,17 +1,14 @@
>  { config, lib, pkgs, ... }:
> -
>  with pkgs;

please look at it again
