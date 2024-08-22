From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTest.nix-upgrade: init
Date: Thu, 22 Aug 2024 12:35:08 +0000
Message-ID: <335672.rc1726972841@nixpkgs.nixlore.dev>
In-Reply-To: <335672.patch.33b5aab88f60@nixpkgs.nixlore.dev>
References: <335672@nixpkgs.nixlore.dev> <335672.patch.33b5aab88f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335672#discussion_r1726972841
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix/upgrade.nix b/nixos/tests/nix/upgrade.nix
> @@ -0,0 +1,111 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ tomberek ];
> +
> +  nodes.machine =
> +    { lib, modulesPath, ... }:
> +    {
> +      imports = [ nixos-module ];
> +
> +      virtualisation.memorySize = 9192;

Hmmm, that seems a quite high memory size, is there a good reason for that?
