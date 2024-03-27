From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 14:32:55 +0000
Message-ID: <286140.rc1541235151@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1541218322@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1541218322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1541235151
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -31,7 +31,7 @@ let
>          boot.loader.systemd-boot.enable = true;
>          boot.loader.timeout = 0;
>          boot.loader.efi.canTouchEfiVariables = true;
> -        networking.hostId = "deadbeef";
> +        networking.machineId = "deadbeefdeadbeefdeadbeefdeadbeef";

Because ZFS really has nothing to do with the machine ID.
