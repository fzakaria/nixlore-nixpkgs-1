From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 1.117.0 -> 1.118.1
Date: Wed, 16 Oct 2024 12:08:41 +0000
Message-ID: <348890.rc1802978946@nixpkgs.nixlore.dev>
In-Reply-To: <348890.rc1802407141@nixpkgs.nixlore.dev>
References: <348890@nixpkgs.nixlore.dev> <348890.rc1802407141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348890#discussion_r1802978946
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -91,7 +91,7 @@ in
>      };
>      port = mkOption {
>        type = types.port;
> -      default = 3001;

> > Should this be behind a stateVersion flag?
> 
> I thought about that but I don't think it's necessary since the module hasn't made it to a stable NixOS version yet.

People are still using the unstable branch though. In the end the port number doesn't really matter.
