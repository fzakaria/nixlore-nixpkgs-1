From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed: add option to open firewall ports and libraries for hardware encoding support
Date: Mon, 21 Apr 2025 14:23:35 +0000
Message-ID: <399766.rc2052459270@nixpkgs.nixlore.dev>
In-Reply-To: <399766.rc2051060402@nixpkgs.nixlore.dev>
References: <399766@nixpkgs.nixlore.dev> <399766.rc2051060402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399766#discussion_r2052459270
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/immersed.nix b/nixos/modules/programs/immersed.nix
> @@ -43,6 +49,14 @@ in
>      };
>  
>      environment.systemPackages = [ cfg.package ];
> +
> +    networking.firewall = lib.mkIf cfg.openPorts {

Yeah, maybe that's a good idea for future reference. I'll add it right away.
